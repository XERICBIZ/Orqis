import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:orqis/core/theme/app_theme.dart';
import 'package:orqis/features/settings/screens/abha_id_screen.dart';

void main() {
  Widget buildTestWidget() {
    return MaterialApp(
      theme: AppTheme.theme,
      home: const AbhaIdScreen(),
    );
  }

  group('AbhaIdScreen', () {
    testWidgets('renders ABHA card details and connected facilities', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      expect(find.text('ABHA ID'), findsOneWidget);
      expect(find.text('ABHA CARD'), findsOneWidget);
      expect(find.text('Alex Sharma'), findsOneWidget);
      expect(find.text('91-8273-6451-0928'), findsOneWidget);
      expect(find.text('alex.sharma@abdm'), findsOneWidget);
      expect(find.text('ACTIVE'), findsOneWidget);
      expect(find.text('Connected Health Records'), findsOneWidget);
      expect(find.text('Max Super Speciality Hospital'), findsOneWidget);
    });

    testWidgets('tapping unlink shows confirmation dialog', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      final unlinkButton = find.text('Unlink ABHA Account');
      await tester.ensureVisible(unlinkButton);
      await tester.tap(unlinkButton);
      await tester.pumpAndSettle();

      expect(find.text('Unlink ABHA Account?'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
      expect(find.text('Unlink'), findsOneWidget);
    });
  });
}
