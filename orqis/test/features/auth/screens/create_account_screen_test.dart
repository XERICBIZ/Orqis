import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:orqis/features/auth/screens/create_account_screen.dart';
import 'package:orqis/features/auth/repositories/mock_auth_repository.dart';

void main() {
  group('CreateAccountScreen Widget Tests', () {
    testWidgets('renders create account form fields and Google button', (
      WidgetTester tester,
    ) async {
      final repo = MockAuthRepository(simulateDelay: false);

      await tester.pumpWidget(
        MaterialApp(
          home: CreateAccountScreen(authRepository: repo),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Create your account'), findsOneWidget);
      expect(find.text('Start your Orqis journey.'), findsOneWidget);
      expect(find.text('Full Name'), findsOneWidget);
      expect(find.text('Email or User ID'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
      expect(find.text('Confirm Password'), findsOneWidget);
      expect(find.text('Create Account'), findsOneWidget);
      expect(find.text('Continue with Google'), findsOneWidget);
      expect(find.text('Already have an account? '), findsOneWidget);
      expect(find.text('Sign In'), findsWidgets);
    });

    testWidgets('validates required fields on submission', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: CreateAccountScreen(),
        ),
      );
      await tester.pumpAndSettle();

      final createBtn = find.widgetWithText(FilledButton, 'Create Account');
      await tester.ensureVisible(createBtn);
      await tester.tap(createBtn);
      await tester.pumpAndSettle();

      expect(find.text('Please enter your full name'), findsOneWidget);
    });
  });
}
