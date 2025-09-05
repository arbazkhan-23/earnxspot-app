// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:math';

class ExpensesChart extends StatefulWidget {
  const ExpensesChart({
    super.key,
    this.width,
    this.height,
  });

  final double? width;
  final double? height;

  @override
  State<ExpensesChart> createState() => _ExpensesChartState();
}

class _ExpensesChartState extends State<ExpensesChart> {
  // Data model to manage the progress values for different categories
  double _transportationProgress = 0.3;
  double _shoppingProgress = 0.3;
  double _coffeeProgress = 0.4;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width ?? 300.0, // Set the default width if not provided
      height: widget.height ?? 300.0, // Set the default height if not provided
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          // Circular Progress Indicator
          Center(
            child: Stack(
              alignment: Alignment.center,
              children: <Widget>[
                // Outer Circle (Background)
                CircularProgressIndicator(
                  value: 1.0, // Full circle
                  strokeWidth: 20.0,
                  backgroundColor: Colors.grey.shade300,
                ),
                // Green Circular Progress for Shopping
                CustomPaint(
                  size: Size(200, 200), // Size of the custom painted area
                  painter: ProgressPainter(
                    progress: _shoppingProgress,
                    color: Colors.green,
                    startAngle: -pi / 2, // Start at the top
                  ),
                ),
                // Orange Circular Progress for Transportation
                CustomPaint(
                  size: Size(200, 200),
                  painter: ProgressPainter(
                    progress: _transportationProgress,
                    color: Colors.orange,
                    startAngle: -pi / 2 +
                        (2 *
                            pi *
                            _shoppingProgress), // Adjust based on Shopping progress
                  ),
                ),
                // Dark Coffee Circular Progress (additional color for coffee)
                CustomPaint(
                  size: Size(200, 200),
                  painter: ProgressPainter(
                    progress: _coffeeProgress,
                    color: Color(0xFF105D38), // Dark Coffee Color
                    startAngle: -pi / 2 +
                        (2 *
                            pi *
                            (_shoppingProgress +
                                _transportationProgress)), // Adjust based on both Shopping and Transportation progress
                  ),
                ),
                // Inner Circle with Coffee Logo
                ClipOval(
                  child: Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(
                      Icons.local_cafe, // Coffee Cup Icon
                      size: 40.0,
                      color: Color(0xFF105D38), // Dark Coffee Color for Icon
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20), // Space between chart and controls

          // Legend for the chart (dots and labels)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              _buildLegendDot(Colors.orange),
              const SizedBox(width: 5),
              _buildLegendText("Transportation"),
              const SizedBox(width: 20),
              _buildLegendDot(Colors.green),
              const SizedBox(width: 5),
              _buildLegendText("Shopping"),
              const SizedBox(width: 20),
              _buildLegendDot(Color(0xFF105D38)),
              const SizedBox(width: 5),
              _buildLegendText("Coffee"),
            ],
          ),
        ],
      ),
    );
  }

  /// Helper method to build a single dot for the legend
  Widget _buildLegendDot(Color color) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }

  /// Helper method to build legend text for each category
  Widget _buildLegendText(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 16),
    );
  }
}

// Custom painter for drawing the circular progress
class ProgressPainter extends CustomPainter {
  final double progress;
  final Color color;
  final double startAngle;

  ProgressPainter({
    required this.progress,
    required this.color,
    required this.startAngle,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 20
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final arcAngle = 2 * pi * progress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      arcAngle,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
