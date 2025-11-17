import 'package:flutter/material.dart';

// 6.b) Apply styling using themes and custom styles.

class Exp6bThemesStyling extends StatelessWidget {
  const Exp6bThemesStyling({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("6b. Themes & Styling"),
        backgroundColor: Colors.purple.shade900,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. Global Theme Styling ---
            Text(
              "1. Global Theme Styling",
              // 6.b) This Text widget automatically uses the 'headlineSmall'
              // style defined in the app's overall ThemeData (in main.dart).
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 10),
            const Text(
              "These widgets pull their colors and font styles directly from the main theme, ensuring consistency.",
            ),
            const SizedBox(height: 20),
            const Card(
              // This Card's color, shape, and shadow come from the 'cardTheme'.
              child: ListTile(
                leading: Icon(Icons.palette),
                title: Text("Theme-Styled Card"),
                subtitle: Text("This uses default Card theme."),
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: ElevatedButton(
                onPressed: () {},
                // This button uses the 'elevatedButtonTheme' from the main theme.
                child: const Text("Theme Button"),
              ),
            ),
            const Divider(height: 40, thickness: 1),

            // --- 2. Custom Inline Styling ---
            Text(
              "2. Custom Inline Styling",
              // 6.b) Applying a custom, one-off style directly to a widget.
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.purple.shade200,
                shadows: const [
                  Shadow(
                    blurRadius: 10.0,
                    color: Colors.black,
                    offset: Offset(2.0, 2.0),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "This styling is applied 'inline' and overrides the global theme for this specific widget.",
            ),
            const SizedBox(height: 20),
            Container(
              // 6.b) Using BoxDecoration for complex custom styling
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade800, Colors.blue.shade600],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12.0),
                border: Border.all(color: Colors.blue.shade200, width: 2),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black45,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: const Center(
                child: Text(
                  "This Container has custom gradient, border, and shadow.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
