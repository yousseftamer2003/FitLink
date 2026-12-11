import 'dart:async';

import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/core/helpers/local_storage_helper.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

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

  /// One start-up shared by every caller. Signing in and starting the app can
  /// both land before Firebase is ready; without this the first caller gave up
  /// and the phone was never registered for the account that just signed in.
  Future<void>? _startUp;

  final StreamController<RemoteMessage> _foregroundMessages =
      StreamController<RemoteMessage>.broadcast();

  StreamSubscription<String>? _registrationSubscription;
  StreamSubscription<RemoteMessage>? _messageSubscription;
  StreamSubscription<RemoteMessage>? _openedSubscription;
  _ResumeSync? _resumeSync;

  bool _ready = false;
  NotificationSettings? _settings;

  bool get isReady => _ready;

  /// Whether this phone lets the app post notifications. False means Firebase
  /// accepts the push and Android drops it, which looks like "nothing arrived".
  bool get canShowNotifications {
    final status = _settings?.authorizationStatus;

    return status == AuthorizationStatus.authorized ||
        status == AuthorizationStatus.provisional;
  }

  /// Pushes that arrive while the app is open. Android shows nothing for those
  /// on its own, so the app draws them itself.
  Stream<RemoteMessage> get foregroundMessages => _foregroundMessages.stream;

  /// Call once at startup. Safe when Firebase is not configured yet: the app
  /// runs without push instead of crashing.
  Future<void> initialize() => _startUp ??= _startUpPush();

  Future<void> _startUpPush() async {
    try {
      await Firebase.initializeApp();
      FirebaseMessaging.onBackgroundMessage(handleBackgroundPush);
      _settings = await FirebaseMessaging.instance.getNotificationSettings();
    } catch (error, stackTrace) {
      debugPrint('Push notifications are unavailable: $error');
      debugPrintStack(stackTrace: stackTrace);
      return;
    }

    _ready = true;

    // Firebase re-issues the token on reinstall, restore, or data clear.
    _registrationSubscription = FirebaseMessaging.instance.onRegistered.listen(
      _registerToken,
    );

    _messageSubscription = FirebaseMessaging.onMessage.listen((message) {
      if (!_foregroundMessages.isClosed) {
        _foregroundMessages.add(message);
      }
    });

    _openedSubscription = FirebaseMessaging.onMessageOpenedApp.listen((message) {
      if (!_foregroundMessages.isClosed) {
        _foregroundMessages.add(message);
      }
    });

    final resumeSync = _ResumeSync(this);
    _resumeSync = resumeSync;
    WidgetsBinding.instance.addObserver(resumeSync);

    await _syncTokenNow();
  }

  /// Asks for the notification permission at the moment it makes sense, right
  /// after someone signs in, and registers the phone. Returns whether
  /// notifications can actually reach the screen.
  Future<bool> ensurePermission() async {
    await initialize();

    if (!_ready) return false;

    var settings = await FirebaseMessaging.instance.getNotificationSettings();

    if (settings.authorizationStatus == AuthorizationStatus.notDetermined) {
      try {
        settings = await FirebaseMessaging.instance.requestPermission(
          alert: true,
          badge: true,
          sound: true,
        );
      } catch (error) {
        debugPrint('Unable to ask for the notification permission: $error');
      }
    }

    _settings = settings;

    if (!canShowNotifications) {
      debugPrint(
        'Notifications are turned off on this phone: '
        '${settings.authorizationStatus}',
      );

      return false;
    }

    await _syncTokenNow();

    return true;
  }

  /// Sends the current token to the backend for the signed-in account. Called
  /// at startup, after login, and after registration.
  Future<void> syncToken() async {
    await initialize();
    await _syncTokenNow();
  }

  Future<void> _syncTokenNow() async {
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
    await _messageSubscription?.cancel();
    await _openedSubscription?.cancel();

    final resumeSync = _resumeSync;
    if (resumeSync != null) {
      WidgetsBinding.instance.removeObserver(resumeSync);
    }

    await _foregroundMessages.close();
  }
}

/// Re-registers the phone every time the app comes back to the screen. A
/// registration that failed while the phone was offline, or a notification
/// permission granted later from the phone's settings, is picked up here
/// instead of waiting for the next sign-in.
class _ResumeSync with WidgetsBindingObserver {
  _ResumeSync(this._pushNotifications);

  final PushNotifications _pushNotifications;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _pushNotifications.syncToken();
    }
  }
}
