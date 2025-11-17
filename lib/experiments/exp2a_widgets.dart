import 'package:flutter/material.dart';

// 2.a) Explore various Flutter widgets (Text, Image, Container, etc.)

class Exp2aWidgets extends StatefulWidget {
  const Exp2aWidgets({super.key});

  @override
  State<Exp2aWidgets> createState() => _Exp2aWidgetsState();
}

class _Exp2aWidgetsState extends State<Exp2aWidgets>
    with SingleTickerProviderStateMixin {
  // State for interactive widgets
  double _containerSize = 100.0;
  Color _containerColor = Colors.blue;
  double _opacity = 1.0;
  late AnimationController _iconController;

  @override
  void initState() {
    super.initState();
    _iconController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _iconController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("2a. Widgets Showcase"),
        backgroundColor: Colors.deepPurple.shade900,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle("1. Text Widget"),
            const Text(
              "This is a Text widget. You can style it with fonts, colors, and sizes.",
              style: TextStyle(
                fontSize: 18,
                fontStyle: FontStyle.italic,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 20),
            _buildSectionTitle("2. Image Widget"),
            const Text("Loading an image from the network:"),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.network(
                'logo.png',
                // Professional loading and error handling
                loadingBuilder: (context, child, progress) {
                  return progress == null
                      ? child
                      : const Center(child: CircularProgressIndicator());
                },
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.error, color: Colors.red);
                },
              ),
            ),
            const SizedBox(height: 20),
            _buildSectionTitle("3. AnimatedContainer Widget"),
            const Text("An interactive, animated container."),
            const SizedBox(height: 10),
            Center(
              // 2.a) Animated version of Container
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                curve: Curves.fastOutSlowIn,
                width: _containerSize,
                height: _containerSize,
                decoration: BoxDecoration(
                  color: _containerColor,
                  borderRadius: BorderRadius.circular(_containerSize / 5),
                ),
              ),
            ),
            Slider(
              min: 50.0,
              max: 200.0,
              value: _containerSize,
              onChanged: (value) => setState(() {
                _containerSize = value;
                _containerColor =
                    Colors.primaries[value.toInt() % Colors.primaries.length];
              }),
            ),
            const SizedBox(height: 20),
            _buildSectionTitle("4. Icon & AnimatedOpacity"),
            const Text("An animated Icon and a fading button."),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Animated Icon
                RotationTransition(
                  turns: _iconController,
                  child:
                      Icon(Icons.settings, size: 50, color: Colors.grey.shade400),
                ),
                // Animated Opacity
                AnimatedOpacity(
                  opacity: _opacity,
                  duration: const Duration(milliseconds: 500),
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal),
                    child: const Text("I can fade!"),
                  ),
                ),
              ],
            ),
            Slider(
              min: 0.0,
              max: 1.0,
              value: _opacity,
              onChanged: (value) => setState(() => _opacity = value),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.deepPurple.shade200,
        ),
      ),
    );
  }
}
