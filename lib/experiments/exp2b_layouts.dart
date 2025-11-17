import 'package:flutter/material.dart';

// 2.b) Implement different layout structures using Row, Column, and Stack widgets.

class Exp2bLayouts extends StatefulWidget {
  const Exp2bLayouts({super.key});

  @override
  State<Exp2bLayouts> createState() => _Exp2bLayoutsState();
}

class _Exp2bLayoutsState extends State<Exp2bLayouts> {
  // State for Row
  MainAxisAlignment _rowMainAxisAlignment = MainAxisAlignment.start;
  CrossAxisAlignment _rowCrossAxisAlignment = CrossAxisAlignment.center;

  // State for Column
  MainAxisAlignment _colMainAxisAlignment = MainAxisAlignment.start;
  CrossAxisAlignment _colCrossAxisAlignment = CrossAxisAlignment.center;

  // State for Stack
  bool _stackToggled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("2b. Layouts (Row, Column, Stack)"),
        backgroundColor: Colors.deepPurple.shade900,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // --- Row Demo ---
            _buildSectionTitle("Row", Colors.blue),
            _buildLayoutContainer(
              height: 150,
              // 2.b) Row
              child: Row(
                mainAxisAlignment: _rowMainAxisAlignment,
                crossAxisAlignment: _rowCrossAxisAlignment,
                children: const [
                  AnimatedBox(color: Colors.blue, text: "R1"),
                  AnimatedBox(color: Colors.lightBlue, text: "R2"),
                  AnimatedBox(color: Colors.blueAccent, text: "R3"),
                ],
              ),
            ),
            _buildAxisAlignmentControls(
              (main) => setState(() => _rowMainAxisAlignment = main),
              (cross) => setState(() => _rowCrossAxisAlignment = cross),
            ),

            // --- Column Demo ---
            _buildSectionTitle("Column", Colors.green),
            _buildLayoutContainer(
              height: 250,
              // 2.b) Column
              child: Column(
                mainAxisAlignment: _colMainAxisAlignment,
                crossAxisAlignment: _colCrossAxisAlignment,
                children: const [
                  AnimatedBox(color: Colors.green, text: "C1"),
                  AnimatedBox(color: Colors.lightGreen, text: "C2"),
                  AnimatedBox(color: Colors.greenAccent, text: "C3"),
                ],
              ),
            ),
            _buildAxisAlignmentControls(
              (main) => setState(() => _colMainAxisAlignment = main),
              (cross) => setState(() => _colCrossAxisAlignment = cross),
            ),

            // --- Stack Demo ---
            _buildSectionTitle("Stack", Colors.red),
            _buildLayoutContainer(
              height: 200,
              // 2.b) Stack
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const AnimatedBox(
                      color: Colors.red, text: "Base", size: 150),
                  // Animated version of Positioned
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                    top: _stackToggled ? 20 : 80,
                    left: _stackToggled ? 20 : 80,
                    child: const AnimatedBox(
                        color: Colors.redAccent, text: "Top", size: 100),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () => setState(() => _stackToggled = !_stackToggled),
              child: const Text("Animate Stack"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, MaterialColor color) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: color.shade200,
      ),
    );
  }

  Widget _buildLayoutContainer({required Widget child, required double height}) {
    return Container(
      height: height,
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.black38,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white24),
      ),
      child: child,
    );
  }

  Widget _buildAxisAlignmentControls(
    Function(MainAxisAlignment) onMainChanged,
    Function(CrossAxisAlignment) onCrossChanged,
  ) {
    return Card(
      color: Colors.black26,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              children: [
                const Text("Main: "),
                DropdownButton<MainAxisAlignment>(
                  items: MainAxisAlignment.values
                      .map((v) =>
                          DropdownMenuItem(value: v, child: Text(v.name)))
                      .toList(),
                  onChanged: (v) => onMainChanged(v!),
                ),
              ],
            ),
            Row(
              children: [
                const Text("Cross: "),
                DropdownButton<CrossAxisAlignment>(
                  items: CrossAxisAlignment.values
                      .map((v) =>
                          DropdownMenuItem(value: v, child: Text(v.name)))
                      .toList(),
                  onChanged: (v) => onCrossChanged(v!),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// A simple box that animates its layout changes
class AnimatedBox extends StatelessWidget {
  final Color color;
  final String text;
  final double size;
  const AnimatedBox(
      {super.key,
      required this.color,
      required this.text,
      this.size = 60});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: Colors.black54),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(text,
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Colors.black)),
      ),
    );
  }
}
