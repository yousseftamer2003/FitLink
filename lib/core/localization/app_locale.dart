import 'package:fitlink_user/core/helpers/local_storage_helper.dart';
import 'package:flutter/material.dart';

/// Holds the app language and keeps it across launches.
///
/// FitLink is Arabic first, so Arabic is the default until the user picks
/// another language.
class AppLocale extends ChangeNotifier {
  AppLocale._();

  static const String _storageKey = 'app_locale';
  static const Locale defaultLocale = Locale('ar');
  static const List<Locale> supportedLocales = [Locale('ar'), Locale('en')];

  static final AppLocale instance = AppLocale._();

  Locale _locale = defaultLocale;

  Locale get locale => _locale;

  bool get isArabic => _locale.languageCode == 'ar';

  /// Reads the saved language. Call once after local storage is ready.
  void load() {
    final saved = LocalStorageHelper.getString(_storageKey);

    if (saved == null || saved.isEmpty) {
      return;
    }

    _locale = Locale(saved);
  }

  Future<void> change(Locale locale) async {
    if (!supportedLocales.any((item) => item.languageCode == locale.languageCode)) {
      return;
    }

    _locale = Locale(locale.languageCode);
    notifyListeners();
    await LocalStorageHelper.setString(_storageKey, _locale.languageCode);
  }

  Future<void> toggle() {
    return change(isArabic ? const Locale('en') : const Locale('ar'));
  }
}
