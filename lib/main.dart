import 'package:fitlink_user/core/di/dependency_injection.dart';
import 'package:fitlink_user/fitlink_app.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupGetIt();
  runApp(const FitlinkApp());
}