import 'package:flutter/material.dart';

// 4.a) Set up navigation between different screens using Navigator.

class Exp4aNavigation extends StatelessWidget {
  const Exp4aNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("4a. Navigation (Page 1)"),
        backgroundColor: Colors.orange.shade900,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("You are on Page 1", style: TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              child: const Text("Go to Page 2 (with Animation)",
                  style: TextStyle(fontSize: 18)),
              onPressed: () {
                // 4.a) Use Navigator.push
                Navigator.push(
                  context,
                  // Use PageRouteBuilder for a custom animation
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        const SecondPage(),
                    // Use FadeTransition for a professional feel
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                      return FadeTransition(opacity: animation, child: child);
                    },
                    transitionDuration: const Duration(milliseconds: 400),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// The second screen
class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("4a. Navigation (Page 2)"),
        backgroundColor: Colors.red.shade900,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("You are on Page 2", style: TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              child: const Text("Go Back to Page 1",
                  style: TextStyle(fontSize: 18)),
              onPressed: () {
                // 4.a) Use Navigator.pop to go back
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
