import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// Import all experiments
// Experiments 1-5
import 'package:experiments/experiments/exp1a_basics.dart';
import 'package:experiments/experiments/exp1b_dart_basics.dart';
import 'package:experiments/experiments/exp2a_widgets.dart';
import 'package:experiments/experiments/exp2b_layouts.dart';
import 'package:experiments/experiments/exp3a_responsive.dart';
import 'package:experiments/experiments/exp3b_media_queries.dart';
import 'package:experiments/experiments/exp4a_navigation.dart';
import 'package:experiments/experiments/exp4b_named_routes.dart';
import 'package:experiments/experiments/exp5a_stateful_stateless.dart';
import 'package:experiments/experiments/exp5b_provider.dart';

// Experiments 6-10 (Added)
import 'package:experiments/experiments/exp6a_custom_widgets.dart';
import 'package:experiments/experiments/exp6b_themes&styling.dart';
import 'package:experiments/experiments/exp7a_form_design.dart';
import 'package:experiments/experiments/exp7b_form_validation.dart';
import 'package:experiments/experiments/exp8a_animation_framework.dart';
import 'package:experiments/experiments/exp8b_animation_types.dart';
import 'package:experiments/experiments/exp9a_fetching_api_data.dart';
import 'package:experiments/experiments/exp9b_displaying_api_data.dart';
import 'package:experiments/experiments/exp10a_widget_test.dart'; // Assuming class 'Exp10aUnitTesting' is in this file
import 'package:experiments/experiments/exp10b_debugging_tools.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CounterProvider(),
      child: const ExperimentsApp(),
    ),
  );
}

class ExperimentsApp extends StatelessWidget {
  const ExperimentsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Flutter Exp. -23AG1A05D3",
      theme: ThemeData.dark(),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Updated list with all 20 experiments
  final List<Map<String, dynamic>> experiments = const [
    {"title": "1.a Install Flutter/Dart (Info)", "widget": Exp1aBasics()},
    {"title": "1.b Dart Basics Program", "widget": Exp1bDartBasics()},
    {"title": "2.a Widgets Showcase", "widget": Exp2aWidgets()},
    {"title": "2.b Layouts (Row, Column, Stack)", "widget": Exp2bLayouts()},
    {"title": "3.a Responsive UI", "widget": Exp3aResponsive()},
    {"title": "3.b Media Queries + Breakpoints", "widget": Exp3bMediaQueries()},
    {"title": "4.a Navigation Push", "widget": Exp4aNavigation()},
    {"title": "4.b Named Routes", "widget": Exp4bNamedRoutes()},
    {"title": "5.a Stateful vs Stateless", "widget": Exp5aStatefulStateless()},
    {"title": "5.b Provider State Mgmt", "widget": Exp5bProvider()},
    // Added experiments 6-10
    {"title": "6.a Custom Widgets", "widget": Exp6aCustomWidgets()},
    {"title": "6.b Themes & Styling", "widget": Exp6bThemesStyling()},
    {"title": "7.a Form Design", "widget": Exp7aFormDesign()},
    {"title": "7.b Form Validation", "widget": Exp7bFormValidation()},
    {"title": "8.a Animation (Implicit)", "widget": Exp8aAnimationFramework()},
    {"title": "8.b Animation (Explicit)", "widget": Exp8bAnimationTypes()},
    {"title": "9.a Fetch API Data", "widget": Exp9aApiFetch()},
    {"title": "9.b Display API Data", "widget": Exp9bApiDisplay()},
    {"title": "10.a Widget Testing", "widget": Exp10aUnitTesting()},
    {"title": "10.b Debugging Tools", "widget": Exp10bDebuggingTools()},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🚀 Flutter Experiments by B.RAHUL - 23AG1A05D3")),
      body: ListView.builder(
        itemCount: experiments.length,
        itemBuilder: (context, index) {
          var exp = experiments[index];
          return Card(
            color: Colors.teal.shade900,
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(
                exp["title"],
                style: const TextStyle(fontSize: 18),
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => exp["widget"]),
              ),
            ),
          );
        },
      ),
    );
  }
}

