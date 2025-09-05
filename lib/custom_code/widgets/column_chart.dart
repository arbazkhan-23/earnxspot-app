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

class ColumnChart extends StatelessWidget {
  const ColumnChart({
    super.key,
    this.width,
    this.height,
  });

  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: height ?? 300, // Set the height to default value if not provided
      child: GroupedBarChart(),
    );
  }
}

class ChartGroupData {
  final String week;
  final double greenValue;
  final double yellowValue;

  const ChartGroupData({
    required this.week,
    required this.greenValue,
    required this.yellowValue,
  });
}

class GroupedBarChart extends StatelessWidget {
  const GroupedBarChart({super.key});

  final double maxY = 4000.0; // Maximum value (5k in this case)
  final double barWidth = 20.0;
  final double barSpacing = 6.0; // Adjust bar spacing to make it more distinct
  final double groupSpacing = 20.0; // More spacing between groups
  final double yAxisLabelWidth = 60.0; // Fixed width for Y-axis labels

  final List<ChartGroupData> chartData = const [
    ChartGroupData(week: 'Week 1', greenValue: 1000, yellowValue: 300),
    ChartGroupData(week: 'Week 2', greenValue: 1800, yellowValue: 1300),
    ChartGroupData(week: 'Week 3', greenValue: 1600, yellowValue: 1200),
    ChartGroupData(week: 'Week 4', greenValue: 3200, yellowValue: 500),
  ];

  String formatValue(double value) {
    return '\$${(value / 1000).toStringAsFixed(0)}k'; // Format as 0k, 1k, 2k, 3k, etc.
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double chartHeight = constraints.maxHeight - 40; // space for labels

        return Column(
          children: [
            // Main chart area: Y-axis labels on the left, bars and grid lines on the right
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment
                    .stretch, // Make children stretch vertically
                children: [
                  // Y-Axis labels column
                  SizedBox(
                    width: yAxisLabelWidth,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment
                          .spaceBetween, // Distribute labels evenly
                      children: List<Widget>.generate(5, (index) {
                        double value =
                            maxY - (maxY / 4) * index; // 5k, 3k, 1k, 0k
                        return Container(
                          height: chartHeight /
                              5, // Each label segment takes equal vertical space
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 8),
                          child: Text(
                            formatValue(value),
                            style: const TextStyle(fontSize: 12),
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(
                      width: 8), // Gap between Y-axis labels and chart area

                  // Chart bars and horizontal grid lines area
                  Expanded(
                    child: Stack(
                      children: [
                        // Horizontal dashed grid lines
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List<Widget>.generate(5, (index) {
                            return Expanded(
                              // Each horizontal line takes equal vertical space
                              child: Align(
                                alignment: Alignment
                                    .bottomCenter, // Aligns lines to bottom of their segment
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: List.generate(10, (index) {
                                    return Container(
                                      height: 1,
                                      width: 5,
                                      color: Colors.grey.withOpacity(0.5),
                                    );
                                  }),
                                ),
                              ),
                            );
                          })
                              .reversed
                              .toList(), // Reverse to draw lines from top down visually (4000 to 0)
                        ),
                        // Bars (positioned above the grid lines)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: chartData.map<Widget>((data) {
                            double greenBarHeight =
                                (data.greenValue / maxY) * chartHeight;
                            double yellowBarHeight =
                                (data.yellowValue / maxY) * chartHeight;

                            return Expanded(
                              // Each bar group takes equal horizontal space
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment
                                    .end, // Align bars to the bottom
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .center, // Center the bars within their group space
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Container(
                                        height: greenBarHeight,
                                        width: barWidth,
                                        decoration: BoxDecoration(
                                          color: Colors.green,
                                          borderRadius:
                                              BorderRadius.circular(4),
                                        ),
                                      ),
                                      SizedBox(width: barSpacing),
                                      Container(
                                        height: yellowBarHeight,
                                        width: barWidth,
                                        decoration: BoxDecoration(
                                          color: Colors.yellow[700],
                                          borderRadius:
                                              BorderRadius.circular(4),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(
                                      height:
                                          8), // Space between bars and week label
                                  Text(data.week,
                                      style: const TextStyle(fontSize: 12)),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
                height: 16), // Space at the bottom for overall chart appearance
          ],
        );
      },
    );
  }
}
