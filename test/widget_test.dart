// This import is crucial for testing
import 'package:flutter_test/flutter_test.dart';
import 'package:experiments/main.dart';
import 'package:flutter/material.dart';

// 10.a) Import the file that contains the widget we want to test
// Note: You might need to adjust this import path based on your project's name
import 'package:experiments/experiments/exp10a_widget_test.dart';

void main() {
  // 'group' allows us to organize related tests together

  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ExperimentsApp());

    // Since your app no longer has a counter by default,
    // you might want to test something else instead.
    // For example: check if the home page title exists.
    expect(find.text("🚀 Flutter Experiments"), findsOneWidget);
    group('CounterWidget Tests', () {
      // 10.a) testWidgets is the main function for widget testing
      testWidgets('Counter starts at 0', (WidgetTester tester) async {
        // Build our widget and trigger a frame.
        // We wrap it in a MaterialApp to provide theme/mediaquery context
        await tester.pumpWidget(const MaterialApp(home: CounterWidget()));

        // 'find' is used to locate widgets in the test environment.
        // We are looking for a widget that displays the text '0'.
        final findCounterText = find.text('0');

        // 'expect' verifies that our finding is correct.
        // 'findsOneWidget' asserts that exactly one widget with '0' is found.
        expect(findCounterText, findsOneWidget);

        // Verify that the counter text '1' is NOT present.
        expect(find.text('1'), findsNothing);
      });

      testWidgets('Tapping increment button updates counter', (
        WidgetTester tester,
      ) async {
        // Build the widget
        await tester.pumpWidget(const MaterialApp(home: CounterWidget()));

        // 1. Verify the counter starts at 0
        // We can also find by the Key we defined in the widget
        expect(find.byKey(const ValueKey('counter_text')), findsOneWidget);
        expect(find.text('0'), findsOneWidget);
        expect(find.text('1'), findsNothing);

        // 2. Find the increment button
        final incrementButton = find.byKey(const ValueKey('increment_button'));
        expect(incrementButton, findsOneWidget);

        // 3. Simulate a tap on the button
        await tester.tap(incrementButton);

        // 4. Rebuild the widget tree after the state change
        // 'pump' advances the animation frame
        await tester.pump();

        // 5. Verify the counter text has changed from 0 to 1
        expect(find.text('0'), findsNothing);
        expect(find.text('1'), findsOneWidget);
      });
    });
  });
}
