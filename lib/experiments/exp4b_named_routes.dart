import 'package:flutter/material.dart';

// 4.b) Implement navigation with named routes.
//
// !!!!!!!!!!!!! IMPORTANT !!!!!!!!!!!!!
// This file will NOT work unless you set up routes in your `main.dart` file.
// You need to change `MaterialApp` to look like this:
//
// return MaterialApp(
//   title: "Flutter Experiments",
//   theme: ThemeData.dark(),
//   // home: const HomePage(), // Remove 'home'
//   initialRoute: '/',         // Set the initial route
//   routes: {
//     '/': (context) => const HomePage(), // Your home page
//     '/exp4b': (context) => const Exp4bNamedRoutes(), // This experiment
//     '/exp4b_details': (context) => const Exp4bDetailsPage(), // The details page
//   },
// );
// !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

class Exp4bNamedRoutes extends StatelessWidget {
  const Exp4bNamedRoutes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("4b. Named Routes (Home)"),
        backgroundColor: Colors.orange.shade900,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "This page demonstrates navigating by 'name' instead of by 'widget'.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 10),
              const SelectableText(
                "Make sure 'routes' are set in main.dart!",
                style: TextStyle(
                    fontFamily: 'monospace', backgroundColor: Colors.black54),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                icon: const Icon(Icons.account_tree),
                label: const Text("Go to '/exp4b_details'",
                    style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                onPressed: () {
                  // 4.b) This is how you navigate using a named route.
                  Navigator.pushNamed(context, '/exp4b_details');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// A simple details page to navigate TO.
// This widget can be in this file, or its own file.
class Exp4bDetailsPage extends StatelessWidget {
  const Exp4bDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Details Page"),
        backgroundColor: Colors.red.shade900,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("You are on the '/exp4b_details' route.",
                style: TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Go Back"),
            ),
          ],
        ),
      ),
    );
  }
}
