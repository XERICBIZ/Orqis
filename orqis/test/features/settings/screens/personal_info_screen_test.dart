import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:orqis/core/theme/app_theme.dart';
import 'package:orqis/features/settings/screens/personal_info_screen.dart';

void main() {
  Widget buildTestWidget() {
    return MaterialApp(
      theme: AppTheme.theme,
      home: const PersonalInfoScreen(),
    );
  }

  group('PersonalInfoScreen', () {
    testWidgets('renders all personal info fields correctly', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      expect(find.text('Personal Information'), findsOneWidget);
      expect(find.text('Alex Sharma'), findsOneWidget);
      expect(find.text('alex.sharma@example.com'), findsOneWidget);
      expect(find.text('+91 98765 43210'), findsOneWidget);
      expect(find.text('14 Aug 1992'), findsOneWidget);
      expect(find.text('O+'), findsOneWidget);
      expect(find.text('+91 98765 00000'), findsOneWidget);
      expect(find.text('Save Changes'), findsOneWidget);
    });

    testWidgets('tapping save changes shows snackbar feedback', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      final saveButton = find.text('Save Changes');
      await tester.ensureVisible(saveButton);
      await tester.tap(saveButton);
      await tester.pump();

      expect(
        find.text('Personal information updated successfully'),
        findsOneWidget,
      );
    });
  });
}
