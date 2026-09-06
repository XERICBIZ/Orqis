import 'package:flutter_test/flutter_test.dart';
import 'package:orqis/app.dart';
import 'package:orqis/core/locale/locale_controller.dart';

void main() {
  testWidgets('App starts with ORQIS Splash screen and transitions to Welcome', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(MyApp(localeController: LocaleController()));
    await tester.pump();

    // Verify splash screen rendered
    expect(find.text('O R Q I S'), findsOneWidget);
    expect(find.text('Your health is one scan away.'), findsOneWidget);

    // Transition through splash timer
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // Verify Welcome screen reached
    expect(find.text('Welcome to Orqis'), findsOneWidget);
    expect(find.text('Create Account'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });
}
