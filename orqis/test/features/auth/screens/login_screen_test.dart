import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:orqis/features/auth/screens/login_screen.dart';
import 'package:orqis/features/auth/repositories/mock_auth_repository.dart';

void main() {
  group('LoginScreen Widget Tests', () {
    testWidgets('renders login form card and fields correctly', (
      WidgetTester tester,
    ) async {
      final repo = MockAuthRepository(simulateDelay: false);

      await tester.pumpWidget(
        MaterialApp(
          home: LoginScreen(authRepository: repo),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('ORQIS'), findsWidgets);
      expect(find.text('Your space starts here.'), findsOneWidget);
      expect(find.text('Welcome back'), findsOneWidget);
      expect(find.text('Sign in to continue to Orqis.'), findsOneWidget);
      expect(find.text('Email or User ID'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
      expect(find.text('Forgot password?'), findsOneWidget);
      expect(find.text('Sign In'), findsOneWidget);
      expect(find.text('Continue with Google'), findsOneWidget);
      expect(find.text("Don't have an account? "), findsOneWidget);
      expect(find.text('Create account'), findsOneWidget);
      expect(find.text('SYSTEM STATUS: SECURE'), findsOneWidget);
    });

    testWidgets('validates empty inputs on Sign In button tap', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: LoginScreen(),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
      await tester.pumpAndSettle();

      expect(find.text('Please enter your email or user ID'), findsOneWidget);
    });

    testWidgets('tapping forgot password opens reset dialog', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: LoginScreen(),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Forgot password?'));
      await tester.pumpAndSettle();

      expect(find.text('Reset Password'), findsOneWidget);
      expect(find.text('Send Link'), findsOneWidget);
    });
  });
}
