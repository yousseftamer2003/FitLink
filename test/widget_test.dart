import 'package:fitlink_user/fitlink_app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Onboarding screen loads with FitLink branding', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FitlinkApp());
    await tester.pump();

    expect(find.text('FitLink'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
    expect(find.textContaining('Your Fitness Journey'), findsOneWidget);
  });
}
