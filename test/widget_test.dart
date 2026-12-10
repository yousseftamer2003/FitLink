import 'package:fitlink_user/core/di/dependency_injection.dart';
import 'package:fitlink_user/core/localization/app_locale.dart';
import 'package:fitlink_user/fitlink_app.dart';
import 'package:fitlink_user/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await setupGetIt();
  });

  testWidgets('onboarding screen loads with the arabic copy by default', (
    tester,
  ) async {
    await tester.pumpWidget(const FitlinkApp());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    final l10n = await AppLocalizations.delegate.load(const Locale('ar'));

    expect(find.text('FitLink'), findsOneWidget);
    expect(find.text(l10n.onboardingSkip), findsOneWidget);
    expect(
      find.textContaining(l10n.onboardingPage1Title.split('\n').first),
      findsOneWidget,
    );
  });

  testWidgets('onboarding screen follows the selected language', (
    tester,
  ) async {
    await AppLocale.instance.change(const Locale('en'));

    await tester.pumpWidget(const FitlinkApp());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    final l10n = await AppLocalizations.delegate.load(const Locale('en'));

    expect(find.text(l10n.onboardingSkip), findsOneWidget);
    expect(
      find.textContaining(l10n.onboardingPage1Title.split('\n').first),
      findsOneWidget,
    );

    await AppLocale.instance.change(const Locale('ar'));
  });
}
