import 'package:flutter/material.dart';

// 3.a) Design a responsive UI that adapts to different screen sizes.
// This example uses LayoutBuilder.

class Exp3aResponsive extends StatelessWidget {
  const Exp3aResponsive({super.key});

  // Sample data
  final List<Map<String, dynamic>> _items = const [
    {"icon": Icons.photo_camera, "title": "Camera"},
    {"icon": Icons.palette, "title": "Art"},
    {"icon": Icons.map, "title": "Map"},
    {"icon": Icons.music_note, "title": "Music"},
    {"icon": Icons.data_usage, "title": "Data"},
    {"icon": Icons.settings, "title": "Settings"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("3a. Responsive UI (LayoutBuilder)"),
        backgroundColor: Colors.teal.shade900,
      ),
      // 3.a) LayoutBuilder gives us the constraints of the PARENT widget
      body: LayoutBuilder(
        builder: (context, constraints) {
          // We define a "breakpoint"
          const double breakpoint = 600.0;

          // We use AnimatedSwitcher to make the layout change look professional
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 600),
            transitionBuilder: (child, animation) {
              return FadeTransition(opacity: animation, child: child);
            },
            child: constraints.maxWidth < breakpoint
                ? _buildMobileLayout() // Use list for narrow screens
                : _buildTabletLayout(), // Use grid for wide screens
          );
        },
      ),
    );
  }

  // Mobile Layout: A simple ListView
  Widget _buildMobileLayout() {
    // Key is needed for AnimatedSwitcher to know the child has changed
    return ListView.builder(
      key: const ValueKey('mobile'),
      itemCount: _items.length,
      itemBuilder: (context, index) {
        final item = _items[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            leading: Icon(item['icon'], size: 30, color: Colors.teal.shade200),
            title: Text(item['title'], style: const TextStyle(fontSize: 18)),
            trailing: const Icon(Icons.arrow_forward_ios),
          ),
        );
      },
    );
  }

  // Tablet/Desktop Layout: A GridView
  Widget _buildTabletLayout() {
    // Key is needed for AnimatedSwitcher to know the child has changed
    return GridView.builder(
      key: const ValueKey('tablet'),
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // 3 items per row
        childAspectRatio: 1.5,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: _items.length,
      itemBuilder: (context, index) {
        final item = _items[index];
        return Card(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(item['icon'], size: 40, color: Colors.teal.shade200),
              const SizedBox(height: 10),
              Text(item['title'], style: const TextStyle(fontSize: 18)),
            ],
          ),
        );
      },
    );
  }
}
