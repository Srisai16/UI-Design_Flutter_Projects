import 'package:flutter/material.dart';

// 10.a) Write unit tests for UI components.

class Exp10aUnitTesting extends StatelessWidget {
  const Exp10aUnitTesting({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("10a. Unit & Widget Testing"),
        backgroundColor: Colors.grey.shade800,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Widget Under Test",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 10),
            const Text(
              "This 'CounterWidget' is the component we will be testing.",
            ),
            const SizedBox(height: 10),
            // This is the widget we will test
            const CounterWidget(),

            const Divider(height: 30, thickness: 1),

            Text(
              "What is Widget Testing?",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 10),
            const Text(
              "Widget tests verify that a widget's UI looks and behaves as expected. We can tap buttons, find text, and verify that the state changes correctly.\n\n"
              "These tests are run in a separate 'test' environment, not in the app itself.\n",
            ),
            const Text(
              "We've created a test file for the 'CounterWidget' above. You can find it in:\n",
            ),
            const SelectableText(
              "test/exp10a_widget_test.dart",
              style: TextStyle(
                fontFamily: 'monospace',
                backgroundColor: Colors.black54,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "To run this test, open your terminal and execute:\n",
            ),
            const SelectableText(
              "flutter test test/exp10a_widget_test.dart",
              style: TextStyle(
                fontFamily: 'monospace',
                backgroundColor: Colors.black54,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A simple widget that we can test.
class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;

  void _increment() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Counter',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Text(
              '$_counter',
              // 10.a) We use a Key to find this specific widget in our test
              key: const ValueKey('counter_text'),
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              // 10.a) We use another Key to find this button
              key: const ValueKey('increment_button'),
              onPressed: _increment,
              icon: const Icon(Icons.add),
              label: const Text("Increment"),
            )
          ],
        ),
      ),
    );
  }
}