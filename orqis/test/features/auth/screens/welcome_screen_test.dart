import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:orqis/features/auth/screens/welcome_screen.dart';
import 'package:orqis/features/auth/repositories/mock_auth_repository.dart';

void main() {
  group('WelcomeScreen Widget Tests', () {
    testWidgets('renders all welcome elements, buttons and badges', (
      WidgetTester tester,
    ) async {
      final repo = MockAuthRepository(simulateDelay: false);

      await tester.pumpWidget(
        MaterialApp(
          home: WelcomeScreen(authRepository: repo),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('ORQIS'), findsWidgets);
      expect(find.text('SECURE TELEMETRY NODES'), findsOneWidget);
      expect(find.text('Welcome to Orqis'), findsOneWidget);
      expect(find.text('Create Account'), findsOneWidget);
      expect(find.text('Sign In'), findsOneWidget);
      expect(find.text('OR CONTINUE WITH'), findsOneWidget);
      expect(find.text('Continue with Google'), findsOneWidget);
      expect(find.text('256–BIT ENCRYPTED  ·  PRIVACY FIRST'), findsOneWidget);
      expect(find.text('Terms of Protocol  ·  Privacy Architecture'), findsOneWidget);
    });

    testWidgets('tapping help icon opens about dialog', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: WelcomeScreen(),
        ),
      );
      await tester.pumpAndSettle();

      final helpButton = find.byTooltip('Help');
      expect(helpButton, findsOneWidget);
      await tester.tap(helpButton);
      await tester.pumpAndSettle();

      expect(find.text('About ORQIS'), findsOneWidget);
      expect(find.text('Got it'), findsOneWidget);
    });
  });
}
