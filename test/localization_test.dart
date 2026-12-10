import 'package:fitlink_user/core/localization/app_locale.dart';
import 'package:fitlink_user/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('arabic is the default app language', () {
    expect(AppLocale.instance.locale.languageCode, 'ar');
    expect(
      AppLocale.supportedLocales.map((locale) => locale.languageCode),
      containsAll(['ar', 'en']),
    );
  });

  testWidgets('arabic strings render and the layout flips to rtl', (
    tester,
  ) async {
    late AppLocalizations l10n;
    late TextDirection direction;

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ar'),
        supportedLocales: AppLocale.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Builder(
          builder: (context) {
            l10n = AppLocalizations.of(context);
            direction = Directionality.of(context);

            return Text(l10n.onboardingGetStarted);
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(direction, TextDirection.rtl);
    expect(find.text('يلا نبدأ'), findsOneWidget);
    expect(l10n.navHome, 'الرئيسية');
  });

  testWidgets('english strings render when the language is switched', (
    tester,
  ) async {
    late AppLocalizations l10n;

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        supportedLocales: AppLocale.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Builder(
          builder: (context) {
            l10n = AppLocalizations.of(context);

            return Text(l10n.onboardingGetStarted);
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Get Started'), findsOneWidget);
    expect(l10n.currencyEgp, 'EGP');
  });
}
