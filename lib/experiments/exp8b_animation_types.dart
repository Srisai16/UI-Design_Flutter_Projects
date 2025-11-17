import 'package:flutter/material.dart';

// 8.b) Experiment with different types of animations (fade, slide, etc.).
// This file focuses on EXPLICIT animations, which give you more control.

class Exp8bAnimationTypes extends StatefulWidget {
  const Exp8bAnimationTypes({super.key});

  @override
  State<Exp8bAnimationTypes> createState() => _Exp8bAnimationTypesState();
}

// 8.b) We need a 'TickerProviderStateMixin' for explicit animations
// to tell Flutter when to paint the next frame.
class _Exp8bAnimationTypesState extends State<Exp8bAnimationTypes>
    with TickerProviderStateMixin {
  // --- Controllers for Explicit Animations (Fade, Slide, Scale) ---
  // AnimationController manages the animation's lifecycle (start, stop, etc.)
  late final AnimationController _fadeController;
  late final AnimationController _slideController;
  late final AnimationController _scaleController;

  // Animation defines the value (e.g., opacity) over the controller's duration
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // --- Setup for Fade Animation (Explicit) ---
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    // 8.b) Fade Animation (from 0.0 to 1.0)
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );

    // --- Setup for Slide Animation (Explicit) ---
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    // 8.b) Slide Animation (from 0.5 above, down to its final spot)
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, -0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeInOutBack, // A more dynamic "bouncy" curve
    ));

    // --- Setup for Scale Animation (Explicit) ---
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    // 8.b) Scale Animation (from 0.0 size to 1.0 size)
    _scaleAnimation = CurvedAnimation(
      parent: _scaleController,
      curve: Curves.fastOutSlowIn,
    );

    // Start the animations
    _replayExplicitAnimations();
  }

  @override
  void dispose() {
    // Always dispose controllers to prevent memory leaks!
    _fadeController.dispose();
    _slideController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  void _replayExplicitAnimations() {
    _fadeController.reset();
    _fadeController.forward();

    _slideController.reset();
    _slideController.forward();

    _scaleController.reset();
    _scaleController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("8b. Explicit Animations"),
        backgroundColor: Colors.red.shade900,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Explicit Animation: Slide ---
            // 8.b) SlideTransition
            SlideTransition(
              position: _slideAnimation,
              child: Text(
                "Explicit Animations",
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Explicit animations require an `AnimationController`. They give you full control to start, stop, reverse, and repeat animations. We use widgets like `FadeTransition` or `SlideTransition` to build them.",
            ),
            const SizedBox(height: 30),

            // --- Explicit Animation: Fade ---
            Text(
              "1. FadeTransition",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            Center(
              // 8.b) FadeTransition
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.red.shade800,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    "I'm fading in!",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
            const Divider(height: 40, thickness: 1),

            // --- Explicit Animation: Scale ---
            Text(
              "2. ScaleTransition",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            Center(
              // 8.b) ScaleTransition
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    color: Colors.indigo,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.3), blurRadius: 10)
                    ],
                  ),
                  child: const Center(
                      child: Text("I scale up!",
                          style: TextStyle(fontWeight: FontWeight.bold))),
                ),
              ),
            ),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton.icon(
                onPressed: _replayExplicitAnimations,
                icon: const Icon(Icons.replay),
                label: const Text("Replay All"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
