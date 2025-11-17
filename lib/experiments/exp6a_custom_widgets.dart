import 'package:flutter/material.dart';

// 6.a) Create custom widgets for specific UI elements.

class Exp6aCustomWidgets extends StatelessWidget {
  const Exp6aCustomWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("6a. Custom Widgets"),
        backgroundColor: Colors.purple.shade900,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Reusable Custom Widgets",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 10),
            const Text(
              "These widgets are defined in their own classes. This makes them reusable, testable, and easy to maintain. We can pass in different data (like title, icon) to change their content.",
            ),
            const SizedBox(height: 20),
            // 6.a) Using our first custom widget
            const CustomInfoCard(
              icon: Icons.lightbulb_outline,
              title: "Reusable Custom Widget",
              description:
                  "This 'CustomInfoCard' is its own widget. We can reuse it anywhere and just pass in new data.",
              iconColor: Colors.yellow,
            ),
            const SizedBox(height: 20),
            const CustomInfoCard(
              icon: Icons.rocket_launch_outlined,
              title: "Professional Look",
              description:
                  "By creating custom widgets, we can define a professional and consistent design system for our app.",
              iconColor: Colors.tealAccent,
            ),
            const SizedBox(height: 20),

            // 6.a) Using our second custom widget
            Center(
              child: CustomActionButton(
                text: "Custom Action",
                icon: Icons.touch_app,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Custom Button Tapped!"),
                      backgroundColor: Colors.purple,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 6.a) A custom widget for a reusable info card.
/// This widget is stateless because its content is passed in and doesn't change internally.
class CustomInfoCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color iconColor;

  const CustomInfoCard({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    this.iconColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.purple.shade800, Colors.purple.shade900],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: const [
          BoxShadow(
            color: Colors.black45,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 40),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 6.a) A custom widget for a reusable button.
class CustomActionButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onPressed;

  const CustomActionButton({
    super.key,
    required this.text,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      label: Text(text),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.purple.shade300,
        foregroundColor: Colors.black87,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.0),
        ),
        elevation: 5,
      ),
    );
  }
}
