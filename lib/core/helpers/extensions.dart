import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

extension Localization on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

extension Navigation on BuildContext {
  Future<dynamic> pushNamed(String routeName, {Object? arguments}) {
    return Navigator.pushNamed(this, routeName, arguments: arguments);
  }

  Future<dynamic> pushReplacementNamed(String routeName, {Object? arguments}) {
    return Navigator.pushReplacementNamed(
      this,
      routeName,
      arguments: arguments,
    );
  }

  Future<dynamic> pushNamedAndRemoveUntil(
    String routeName, {
    bool Function(Route<dynamic>)? predicate,
    Object? arguments,
  }) {
    return Navigator.pushNamedAndRemoveUntil(
      this,
      routeName,
      predicate ?? (route) => false,
      arguments: arguments,
    );
  }

  void pop() {
    Navigator.pop(this);
  }

  void openCoachProfile(String coachId) {
    pushNamed(Routes.coachProfile, arguments: coachId);
  }

  void openEditProfile() {
    pushNamed(Routes.editProfile);
  }

  void openNotifications() {
    pushNamed(Routes.notifications);
  }
}