import 'package:flutter/material.dart';

// 1.a) Install Flutter and Dart SDK.

class Exp1aBasics extends StatefulWidget {
  const Exp1aBasics({super.key});

  @override
  State<Exp1aBasics> createState() => _Exp1aBasicsState();
}

class _Exp1aBasicsState extends State<Exp1aBasics>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  List<bool> _stepsDone = [false, false, false, false];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _controller.forward();

    // Animate checklist appearance
    Future.delayed(const Duration(milliseconds: 300),
        () => setState(() => _stepsDone[0] = true));
    Future.delayed(const Duration(milliseconds: 600),
        () => setState(() => _stepsDone[1] = true));
    Future.delayed(const Duration(milliseconds: 900),
        () => setState(() => _stepsDone[2] = true));
    Future.delayed(const Duration(milliseconds: 1200),
        () => setState(() => _stepsDone[3] = true));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("1a. Install Flutter & Dart"),
        backgroundColor: Colors.blueGrey.shade900,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FadeTransition(
              opacity: _animation,
              child: Text(
                "Welcome to Flutter!",
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(color: Colors.blue.shade200),
              ),
            ),
            const SizedBox(height: 10),
            FadeTransition(
              opacity: _animation,
              child: const Text(
                "This experiment is all about getting your environment set up. The Dart SDK is included when you install Flutter, so you only need to follow the official Flutter setup guide.",
                style: TextStyle(fontSize: 16),
              ),
            ),
            const Divider(height: 30, thickness: 1),
            Text(
              "Setup Checklist",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            _buildChecklistItem(
              "1. Download the Flutter SDK",
              "Get the correct zip file for your OS (Windows, macOS, Linux, or ChromeOS) from the official Flutter website.",
              _stepsDone[0],
            ),
            _buildChecklistItem(
              "2. Set up your PATH",
              "This is a critical step! You must add the 'flutter/bin' directory to your system's PATH variable. This lets you run 'flutter' commands from any terminal.",
              _stepsDone[1],
            ),
            _buildChecklistItem(
              "3. Run 'flutter doctor'",
              "Open a new terminal and run this command. It will check your setup and tell you if you're missing anything (like Android Studio, VS Code, or platform toolchains).",
              _stepsDone[2],
            ),
            _buildChecklistItem(
              "4. Install an Editor",
              "Install VS Code (recommended) or Android Studio. Then, add the 'Flutter' and 'Dart' extensions/plugins from the marketplace.",
              _stepsDone[3],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChecklistItem(String title, String subtitle, bool isDone) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          transitionBuilder: (child, animation) {
            return ScaleTransition(scale: animation, child: child);
          },
          child: isDone
              ? Icon(Icons.check_circle,
                  color: Colors.green.shade400, key: const ValueKey('done'))
              : const Icon(Icons.circle_outlined,
                  color: Colors.grey, key: ValueKey('pending')),
        ),
        title: Text(title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 15)),
      ),
    );
  }
}
