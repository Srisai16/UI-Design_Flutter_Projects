import 'package:flutter/material.dart';

// 8.a) Add animations to UI elements using Flutter's animation framework.
// This file introduces IMPLICIT animations, the simplest part of the framework.

class Exp8aAnimationFramework extends StatefulWidget {
  const Exp8aAnimationFramework({super.key});

  @override
  State<Exp8aAnimationFramework> createState() =>
      _Exp8aAnimationFrameworkState();
}

class _Exp8aAnimationFrameworkState extends State<Exp8aAnimationFramework> {
  // --- State for Implicit Animation (AnimatedContainer) ---
  bool _isLarge = false;
  double _size = 100.0;
  Color _color = Colors.cyan;
  BorderRadiusGeometry _borderRadius = BorderRadius.circular(8);
  double _opacity = 1.0;

  void _triggerImplicitAnimation() {
    // 8.a) Just by changing the state variables...
    setState(() {
      if (_isLarge) {
        _size = 100.0;
        _color = Colors.cyan;
        _borderRadius = BorderRadius.circular(8);
        _opacity = 1.0;
      } else {
        _size = 250.0;
        _color = Colors.orange;
        _borderRadius = BorderRadius.circular(50);
        _opacity = 0.5;
      }
      _isLarge = !_isLarge;
    });
    // ...Flutter will automatically animate the changes because
    // we are using 'Animated...' widgets.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("8a. Implicit Animations"),
        backgroundColor: Colors.red.shade900,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Implicit Animations",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 10),
            const Text(
              "Implicit animations are the easiest way to animate. You just change a value (like width, color, or opacity) inside a `setState`, and the `Animated...` widget handles the animation for you over a set `duration`.",
            ),
            const SizedBox(height: 20),
            const Text(
              "Click the box below!",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Center(
              child: GestureDetector(
                onTap: _triggerImplicitAnimation,
                // 8.a) AnimatedContainer rebuilds and animates when its
                // properties (like _size, _color) change.
                child: AnimatedContainer(
                  width: _size,
                  height: _size,
                  decoration: BoxDecoration(
                    color: _color,
                    borderRadius: _borderRadius,
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black38,
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      )
                    ],
                  ),
                  duration: const Duration(milliseconds: 700),
                  // Using a Curve to make the animation non-linear
                  curve: Curves.fastOutSlowIn,
                  child: const Center(
                    child: Text(
                      "Click Me!",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ),
            const Divider(height: 40, thickness: 1),
            Text(
              "AnimatedOpacity",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            const Text(
                "This widget fades its child in or out when the `opacity` value changes."),
            const SizedBox(height: 10),
            // 8.a) This widget is animated by the same `_triggerImplicitAnimation`
            AnimatedOpacity(
              // The opacity is tied to our state variable
              opacity: _opacity,
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeInOut,
              child: Container(
                width: double.infinity,
                height: 100,
                color: Colors.deepPurple,
                child: const Center(
                  child: Text(
                    "I'm fading in and out!",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
