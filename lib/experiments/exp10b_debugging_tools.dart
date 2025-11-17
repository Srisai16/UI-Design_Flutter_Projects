import 'package:flutter/material.dart';

// 10.b) Use Flutter's debugging tools to identify and fix issues.

class Exp10bDebuggingTools extends StatelessWidget {
  const Exp10bDebuggingTools({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("10b. Debugging Tools"),
        backgroundColor: Colors.grey.shade800,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Debugging Tools",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 10),
            const Text(
              "Debugging is the process of finding and fixing errors. Flutter's main debugging tool is DevTools, which can be opened from your IDE (like VS Code or Android Studio).\n",
            ),
            const InfoPoint(
              icon: Icons.developer_mode,
              title: "Hot Reload (⚡)",
              description:
                  "Your fastest debugging tool. Press Ctrl+S (or Cmd+S) to instantly see UI changes without restarting your app. Use Hot Restart (Shift+Ctrl+S) to reset your app's state.",
            ),
            const InfoPoint(
              icon: Icons.bug_report,
              title: "Breakpoints",
              description:
                  "Click in the gutter next to a line number in your IDE to set a breakpoint. When your code runs, it will pause at this line, letting you inspect all variables in scope.",
            ),
            const InfoPoint(
              icon: Icons.bar_chart,
              title: "Flutter Inspector",
              description:
                  "Use the 'Flutter Inspector' tab in DevTools to explore your widget tree, see layouts, and diagnose layout issues (like 'yellow-and-black' overflow errors).",
            ),
            const InfoPoint(
              icon: Icons.memory,
              title: "Memory Profiler",
              description:
                  "Use the 'Memory' tab in DevTools to find 'memory leaks'—objects that are no longer needed but are still taking up memory.",
            ),
            const InfoPoint(
              icon: Icons.speed,
              title: "Performance Profiler",
              description:
                  "Use the 'Performance' tab to find code that is slow and causing your app to 'jank' or stutter. Look for 'janky frames' (red bars) and analyze the 'flame chart'.",
            ),
            const InfoPoint(
              icon: Icons.network_check,
              title: "Network Tab",
              description:
                  "Use the 'Network' tab to inspect all incoming and outgoing API requests (like in Exp. 9a/9b). You can see headers, response bodies, and error codes.",
            ),
          ],
        ),
      ),
    );
  }
}

// A helper widget for the info list
class InfoPoint extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  const InfoPoint(
      {super.key,
      required this.icon,
      required this.title,
      required this.description});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icon, color: Colors.grey.shade300, size: 36),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
      ),
    );
  }
}