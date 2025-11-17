import 'package:flutter/material.dart';

// 3.b) Implement media queries and breakpoints for responsiveness.

class Exp3bMediaQueries extends StatelessWidget {
  const Exp3bMediaQueries({super.key});

  // 3.b) Define our breakpoints
  static const double mobileBreakpoint = 480;
  static const double tabletBreakpoint = 800;

  @override
  Widget build(BuildContext context) {
    // 3.b) Get device info using MediaQuery
    final Size screenSize = MediaQuery.of(context).size;
    final Orientation orientation = MediaQuery.of(context).orientation;

    // Determine device type based on breakpoints
    String deviceType;
    late final Color matchedColor;
    if (screenSize.width < mobileBreakpoint) {
      deviceType = "Mobile";
      matchedColor = Colors.blue.shade800;
    } else if (screenSize.width < tabletBreakpoint) {
      deviceType = "Tablet";
      matchedColor = Colors.green.shade800;
    } else {
      deviceType = "Desktop";
      matchedColor = Colors.purple.shade800;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("3b. Media Queries"),
        backgroundColor: Colors.teal.shade900,
      ),
      // Use AnimatedContainer to smoothly change color
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        color: matchedColor,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Current Device Type:",
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(color: Colors.white70),
                ),
                // AnimatedSwitcher provides a nice fade for the text
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  transitionBuilder: (child, animation) {
                    return FadeTransition(opacity: animation, child: child);
                  },
                  child: Text(
                    deviceType,
                    // Use key to force animation
                    key: ValueKey(deviceType),
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(
                            fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 30),
                _buildInfoCard("Screen Width",
                    "${screenSize.width.toStringAsFixed(1)} px"),
                _buildInfoCard("Screen Height",
                    "${screenSize.height.toStringAsFixed(1)} px"),
                _buildInfoCard("Orientation", orientation.name),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, String value) {
    return Card(
      color: Colors.white.withOpacity(0.1),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(fontSize: 18)),
            Text(value,
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
