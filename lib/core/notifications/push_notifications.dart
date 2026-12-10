import 'dart:async';

import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/core/helpers/local_storage_helper.dart';
import 'package:flutter/foundation.dart';

/// Runs when a push arrives while the app is in the background or closed.
/// Firebase needs a top-level entry point to spin the isolate up.
@pragma('vm:entry-point')
Future<void> handleBackgroundPush(RemoteMessage message) async {
  await Firebase.initializeApp();
}

/// Registers the phone with Firebase Cloud Messaging and hands the device
/// token to the backend, so coach replies, workout reminders and dashboard
/// announcements reach the phone even when the app is closed.
class PushNotifications {
  PushNotifications({required Dio dio}) : _dio = dio;

  final Dio _dio;

  bool _ready = false;
  StreamSubscription<String>? _registrationSubscription;

  bool get isReady => _ready;

  /// Call once at startup. Safe when Firebase is not configured yet: the app
  /// runs without push instead of crashing.
  Future<void> initialize() async {
    if (_ready) return;

    try {
      await Firebase.initializeApp();
      FirebaseMessaging.onBackgroundMessage(handleBackgroundPush);
      await FirebaseMessaging.instance.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
    } catch (error, stackTrace) {
      debugPrint('Push notifications are unavailable: $error');
      debugPrintStack(stackTrace: stackTrace);
      return;
    }

    _ready = true;

    // Firebase re-issues the token on reinstall, restore, or data clear.
    _registrationSubscription = FirebaseMessaging.instance.onRegistered
        .listen(_registerToken);

    await syncToken();
  }

  /// Sends the current token to the backend for the signed-in account. Called
  /// at startup, after login, and after registration.
  Future<void> syncToken() async {
    if (!_ready) return;

    final authToken = LocalStorageHelper.getToken();
    if (authToken == null || authToken.isEmpty) return;

    final token = await _currentToken();
    if (token == null || token.isEmpty) return;

    await _registerToken(token);
  }

  /// Stops this phone from receiving the signed-out account's notifications.
  Future<void> unregister() async {
    if (!_ready) return;

    final token = await _currentToken();
    if (token == null || token.isEmpty) return;

    try {
      await _dio.delete(
        ApiEndPoints.deviceTokens,
        data: {'token': token},
      );
    } catch (error) {
      debugPrint('Unable to unregister the push token: $error');
    }
  }

  /// The registration id Firebase uses to address this phone.
  Future<String?> _currentToken() async {
    try {
      // ignore: deprecated_member_use
      return await FirebaseMessaging.instance.getToken();
    } catch (error) {
      debugPrint('Unable to read the push token: $error');
      return null;
    }
  }

  Future<void> _registerToken(String token) async {
    try {
      await _dio.post(
        ApiEndPoints.deviceTokens,
        data: {
          'token': token,
          'platform': _platformName,
        },
      );
    } catch (error) {
      debugPrint('Unable to register the push token: $error');
    }
  }

  String get _platformName {
    switch (defaultTargetPlatform) {
      case TargetPlatform.iOS:
        return 'ios';
      case TargetPlatform.android:
        return 'android';
      default:
        return 'web';
    }
  }

  Future<void> dispose() async {
    await _registrationSubscription?.cancel();
  }
}
