import 'package:flutter/material.dart';

// 1.b) Write a simple Dart program to understand the language basics.

class Exp1bDartBasics extends StatefulWidget {
  const Exp1bDartBasics({super.key});

  @override
  State<Exp1bDartBasics> createState() => _Exp1bDartBasicsState();
}

class _Exp1bDartBasicsState extends State<Exp1bDartBasics> {
  String _output = "Tap a button to see Dart in action!";
  Key _outputKey = UniqueKey(); // To trigger the animation

  // 1.b) Variables and Types
  void _showVariables() {
    String name = "Flutter"; // String
    int version = 3; // int
    double release = 3.19; // double
    bool isAwesome = true; // bool
    var dynamicVar = "Can be any type"; // Inferred as String
    dynamicVar = "Now it's a new String";

    setState(() {
      _output = """
String name = "$name";
int version = $version;
double release = $release;
bool isAwesome = $isAwesome;
var dynamicVar = "$dynamicVar";
""";
      _outputKey = UniqueKey();
    });
  }

  // 1.b) Functions and Conditionals
  String _greet(String name) {
    if (name.isNotEmpty) {
      return "Hello, $name!";
    } else {
      return "Who are you?";
    }
  }

  void _runFunction() {
    setState(() {
      _output = _greet("Dart");
      _outputKey = UniqueKey();
    });
  }

  // 1.b) Lists and Maps
  void _showCollections() {
    List<String> frameworks = ['Flutter', 'React Native', 'SwiftUI'];
    Map<String, String> features = {
      'Platform': 'Cross-platform',
      'Language': 'Dart',
    };

    setState(() {
      _output = """
List: ${frameworks.join(', ')}
First item: ${frameworks[0]}

Map: ${features.toString()}
Language: ${features['Language']}
""";
      _outputKey = UniqueKey();
    });
  }

  // 1.b) Loops
  void _runLoop() {
    String result = "";
    for (int i = 1; i <= 3; i++) {
      result += "Count: $i\n";
    }
    setState(() {
      _output = result.trim();
      _outputKey = UniqueKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("1b. Dart Basics"),
        backgroundColor: Colors.blueGrey.shade900,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              "Dart Language Showcase",
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            // Animated output console
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.teal.shade300),
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (child, animation) {
                  return FadeTransition(opacity: animation, child: child);
                },
                child: Text(
                  _output,
                  key: _outputKey, // Change key to trigger animation
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Action buttons
            _buildDemoButton(
              "Variables & Types",
              Icons.code,
              Colors.blue,
              _showVariables,
            ),
            _buildDemoButton(
              "Functions & Conditionals",
              Icons.functions,
              Colors.green,
              _runFunction,
            ),
            _buildDemoButton(
              "Collections (Lists & Maps)",
              Icons.data_object,
              Colors.purple,
              _showCollections,
            ),
            _buildDemoButton(
              "Loops (For loop)",
              Icons.repeat,
              Colors.orange,
              _runLoop,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDemoButton(
      String text, IconData icon, MaterialColor color, VoidCallback onPressed) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ElevatedButton.icon(
        icon: Icon(icon),
        label: Text(text),
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color.shade700,
          padding: const EdgeInsets.symmetric(vertical: 16),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
