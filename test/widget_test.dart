import 'package:flutter_test/flutter_test.dart';
import 'package:vibespot/app.dart';
import 'package:vibespot/pages/login_page.dart';
import 'package:vibespot/pages/onboarding_page.dart';
import 'package:vibespot/pages/splash_page.dart';

void main() {
  testWidgets('VibeSpot flow: Splash -> Onboarding -> Login', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const VibeSpotApp());

    expect(find.byType(VibeSpotApp), findsOneWidget);
    expect(find.byType(SplashPage), findsOneWidget);

    await tester.pump(const Duration(seconds: SPLASH_DURATION_SECONDS));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingPage), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.byType(LoginPage), findsOneWidget);
  });
}