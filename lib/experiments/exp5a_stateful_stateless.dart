import 'package:flutter/material.dart';

// 5.a) Learn about stateful and stateless widgets.

class Exp5aStatefulStateless extends StatelessWidget {
  const Exp5aStatefulStateless({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("5a. Stateful vs Stateless"),
        backgroundColor: Colors.cyan.shade900,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // --- Stateless Example ---
            _buildSectionTitle("Stateless Widget", Colors.cyan.shade200),
            const Text(
              "A Stateless widget's properties are immutable (final). It is built once and never rebuilds on its own. It's for static content.",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            const MyStatelessCard(
              icon: Icons.info,
              title: "Static Title",
              description: "This content is fixed and will not change.",
            ),

            const Divider(height: 40, thickness: 1),

            // --- Stateful Example ---
            _buildSectionTitle("Stateful Widget", Colors.green.shade200),
            const Text(
              "A Stateful widget has an internal 'State' object. It can rebuild itself whenever its state changes (using setState()), making it interactive.",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            const MyStatefulCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, Color color) {
    return Text(
      title,
      style:
          TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color),
    );
  }
}

// 5.a) STATELESS WIDGET EXAMPLE
class MyStatelessCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const MyStatelessCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Icon(icon, size: 40, color: Colors.cyan),
            const SizedBox(height: 10),
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 5),
            Text(description),
          ],
        ),
      ),
    );
  }
}

// 5.a) STATEFUL WIDGET EXAMPLE
class MyStatefulCard extends StatefulWidget {
  const MyStatefulCard({super.key});

  @override
  State<MyStatefulCard> createState() => _MyStatefulCardState();
}

class _MyStatefulCardState extends State<MyStatefulCard> {
  // 1. This is the internal "state"
  bool _isToggled = false;
  int _counter = 0;

  void _toggle() {
    // 2. setState() tells Flutter to rebuild this widget
    setState(() {
      _isToggled = !_isToggled;
    });
  }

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
            // Use AnimatedSwitcher for a professional transition
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              transitionBuilder: (child, animation) {
                return FadeTransition(opacity: animation, child: child);
              },
              child: _isToggled
                  ? Icon(Icons.check_circle,
                      key: const ValueKey('on'),
                      size: 40,
                      color: Colors.green)
                  : Icon(Icons.toggle_off,
                      key: const ValueKey('off'),
                      size: 40,
                      color: Colors.grey),
            ),
            const SizedBox(height: 10),
            Text("I am Stateful!",
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 5),
            Text("Counter: $_counter", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _toggle,
                  child: const Text("Toggle Icon"),
                ),
                ElevatedButton(
                  onPressed: _increment,
                  child: const Text("Increment"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
