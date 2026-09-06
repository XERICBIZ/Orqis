import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:orqis/features/auth/screens/splash_screen.dart';

void main() {
  group('SplashScreen Widget Tests', () {
    testWidgets('renders ORQIS wordmark, tagline, and security badge', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: SplashScreen(autoNavigate: false),
        ),
      );
      await tester.pump();

      expect(find.text('O R Q I S'), findsOneWidget);
      expect(find.text('Your health is one scan away.'), findsOneWidget);
      expect(find.text('SECURE HEALTH TECHNOLOGY'), findsOneWidget);
      expect(find.byType(CustomPaint), findsWidgets);
    });

    testWidgets('transitions deterministically after timer expires', (
      WidgetTester tester,
    ) async {
      bool transitioned = false;

      await tester.pumpWidget(
        MaterialApp(
          home: SplashScreen(
            autoNavigate: true,
            delay: const Duration(milliseconds: 500),
            onTransition: () {
              transitioned = true;
            },
          ),
        ),
      );

      expect(transitioned, isFalse);
      await tester.pump(const Duration(milliseconds: 600));
      expect(transitioned, isTrue);
    });

    testWidgets('transitions immediately on user tap', (
      WidgetTester tester,
    ) async {
      bool transitioned = false;

      await tester.pumpWidget(
        MaterialApp(
          home: SplashScreen(
            autoNavigate: false,
            onTransition: () {
              transitioned = true;
            },
          ),
        ),
      );

      expect(transitioned, isFalse);
      await tester.tap(find.byType(SplashScreen));
      expect(transitioned, isTrue);
    });
  });
}
