import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:orqis/core/theme/app_theme.dart';
import 'package:orqis/features/settings/screens/privacy_security_screen.dart';

void main() {
  Widget buildTestWidget() {
    return MaterialApp(
      theme: AppTheme.theme,
      home: const PrivacySecurityScreen(),
    );
  }

  group('PrivacySecurityScreen', () {
    testWidgets('renders security options and privacy settings', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      expect(find.text('Privacy & Security'), findsOneWidget);
      expect(find.text('Account Security'), findsOneWidget);
      expect(find.text('Biometric Lock'), findsOneWidget);
      expect(find.text('Two-Factor Authentication'), findsOneWidget);
      expect(find.text('Data & Privacy'), findsOneWidget);
      expect(find.text('Encrypted Cloud Backup'), findsOneWidget);
      expect(find.text('Anonymous Research Analytics'), findsOneWidget);
      expect(find.text('Danger Zone'), findsOneWidget);
      expect(find.text('Clear Cache & Temp Images'), findsOneWidget);
    });

    testWidgets('tapping delete account shows confirmation dialog', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      final deleteButton = find.text('Delete Account & Data');
      await tester.ensureVisible(deleteButton);
      await tester.tap(deleteButton);
      await tester.pumpAndSettle();

      expect(find.text('Delete Account?'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
      expect(find.text('Delete Permanently'), findsOneWidget);
    });
  });
}
