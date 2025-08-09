import 'package:flutter_test/flutter_test.dart';
import 'package:calcy/main.dart';

void main() {
  testWidgets('Calculator app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CalculatorApp());

    // Verify that our calculator displays initial 0
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '1' button and trigger a frame.
    await tester.tap(find.text('1'));
    await tester.pump();

    // Verify that our display shows '1'
    expect(find.text('1'), findsOneWidget);
    expect(find.text('0'), findsNothing);

    // Tap the '+' button
    await tester.tap(find.text('+'));
    await tester.pump();

    // Tap the '2' button
    await tester.tap(find.text('2'));
    await tester.pump();

    // Tap the '=' button
    await tester.tap(find.text('='));
    await tester.pump();

    // Verify the result is '3'
    expect(find.text('3'), findsOneWidget);
  });
}