import 'package:flutter/material.dart';

class AppNavigator {
  AppNavigator._();

  static final GlobalKey<NavigatorState> key = GlobalKey<NavigatorState>();

  /// The app-wide messenger, so a message that arrives without a screen of its
  /// own (a push while the app is open) can still be shown.
  static final GlobalKey<ScaffoldMessengerState> messengerKey =
      GlobalKey<ScaffoldMessengerState>();

  static NavigatorState? get state => key.currentState;

  static ScaffoldMessengerState? get messenger => messengerKey.currentState;
}
