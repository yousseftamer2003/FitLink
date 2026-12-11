import 'package:fitlink_user/core/localization/app_locale.dart';
import 'package:fitlink_user/core/localization/specialization_names.dart';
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

  test('specialization names from the API render in arabic', () {
    expect(SpecializationNames.label(name: 'Boxing', isArabic: true), 'ملاكمة');
    expect(SpecializationNames.label(name: 'fitness', isArabic: true), 'لياقة بدنية');
    expect(
      SpecializationNames.label(name: 'Online Coaching', isArabic: true),
      'تدريب أونلاين',
    );
    expect(
      SpecializationNames.label(name: 'Calisthenics', isArabic: true),
      'كاليسثينكس',
    );
    expect(
      SpecializationNames.label(name: 'online-coaching', isArabic: true),
      'تدريب أونلاين',
    );
  });

  test('specialization labels keep english when the app is english', () {
    expect(SpecializationNames.label(name: 'Boxing', isArabic: false), 'Boxing');
    expect(
      SpecializationNames.label(
        name: 'Calisthenics',
        nameAr: 'كاليسثينكس',
        isArabic: false,
      ),
      'Calisthenics',
    );
  });

  test('a stored arabic name wins and unknown names fall back to the api name', () {
    expect(
      SpecializationNames.label(
        name: 'Power Yoga',
        nameAr: 'باور يوجا',
        isArabic: true,
      ),
      'باور يوجا',
    );
    expect(
      SpecializationNames.label(name: 'Brand New Sport', isArabic: true),
      'Brand New Sport',
    );
  });

  test('a joined specialization string is translated name by name', () {
    expect(
      SpecializationNames.joinedText(
        'Calisthenics · Online Coaching',
        isArabic: true,
      ),
      'كاليسثينكس · تدريب أونلاين',
    );
  });

  test('the new arabic strings are filled in', () {
    final l10n = lookupAppLocalizations(const Locale('ar'));

    expect(l10n.commonRetry, 'إعادة المحاولة');
    expect(l10n.ntAllCaughtUp, isNotEmpty);
    expect(l10n.cpNoPublicPlans, isNotEmpty);
    expect(l10n.planPriceDuration('300', 30), contains('300'));
    expect(l10n.seGoalBoxing, 'ملاكمة');
  });
}
