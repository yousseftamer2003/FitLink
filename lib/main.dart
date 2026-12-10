import 'dart:async';

import 'package:fitlink_user/core/di/dependency_injection.dart';
import 'package:fitlink_user/core/localization/app_locale.dart';
import 'package:fitlink_user/core/notifications/push_notifications.dart';
import 'package:fitlink_user/fitlink_app.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupGetIt();
  AppLocale.instance.load();

  // Firebase starts in the background so a slow network never holds the first
  // frame back. The app runs without push if Firebase is not configured.
  unawaited(getIt<PushNotifications>().initialize());

  runApp(const FitlinkApp());
}
