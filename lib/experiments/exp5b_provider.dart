import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// 5.b) Implement state management using Provider.
//
// !!!!!!!!!!!!! IMPORTANT !!!!!!!!!!!!!
// 1. Add `provider: ^6.0.0` (or newer) to pubspec.yaml
// 2. Run `flutter pub get`
// 3. Wrap your `ExperimentsApp` in `main.dart` with `ChangeNotifierProvider`
//    (See instructions in the chat)
// !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

// 1. The "State" (ChangeNotifier)
// This class holds the data and logic.
class CounterProvider extends ChangeNotifier {
  int _counter = 0;
  int get counter => _counter; // Public getter

  void increment() {
    _counter++;
    // This is the most important part!
    // It tells all listening widgets to rebuild.
    notifyListeners();
  }

  void reset() {
    _counter = 0;
    notifyListeners();
  }
}

// 2. The UI (View)
class Exp5bProvider extends StatelessWidget {
  const Exp5bProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("5b. Provider State Mgmt"),
        backgroundColor: Colors.cyan.shade900,
        actions: [
          // This button can also access the provider to call methods
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: "Reset Counter",
            onPressed: () {
              // We set listen: false because we are not *displaying* data here,
              // we are just *calling* a method.
              Provider.of<CounterProvider>(context, listen: false).reset();
            },
          )
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "The text below is listening to the Provider state:",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 20),
              
              // 3. Use a Consumer to listen and rebuild
              Consumer<CounterProvider>(
                builder: (context, provider, child) {
                  // This 'builder' function re-runs every time
                  // 'notifyListeners()' is called.
                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, animation) {
                      return ScaleTransition(scale: animation, child: child);
                    },
                    child: Text(
                      provider.counter.toString(),
                      // Use a Key to make the animation work
                      key: ValueKey(provider.counter),
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  );
                },
              ),
              const SizedBox(height: 30),
              const Text(
                "This button is in a different part of the widget tree, but it can update the same state.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 10),
              // This is another widget that can access the state
              const MyIncrementButton(),
            ],
          ),
        ),
      ),
    );
  }
}

// This could be in a completely different file.
// It doesn't need to pass state down.
class MyIncrementButton extends StatelessWidget {
  const MyIncrementButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      icon: const Icon(Icons.add),
      label: const Text("Increment", style: TextStyle(fontSize: 18)),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.cyan,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
      onPressed: () {
        // 4. Access the provider to call the method
        // We set listen: false because this button
        // doesn't need to rebuild, it just needs to call the function.
        Provider.of<CounterProvider>(context, listen: false).increment();
      },
    );
  }
}

