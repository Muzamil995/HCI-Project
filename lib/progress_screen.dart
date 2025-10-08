import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Progress'),
        backgroundColor: Colors.blueAccent,
        leading: const Icon(Icons.arrow_back, color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Average and Readings section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildInfoCard(
                  title: 'Average',
                  value: '126',
                  unit: 'mg/dL',
                  color: Colors.green.shade100,
                  valueColor: Colors.green,
                ),
                _buildInfoCard(
                  title: 'Readings',
                  value: '7',
                  unit: 'total',
                  color: Colors.blue.shade100,
                  valueColor: Colors.blueAccent,
                ),
              ],
            ),
            const SizedBox(height: 20),

            const Text(
              'Last 7 Days',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Line chart section
            Expanded(
              child: LineChart(
                LineChartData(
                  minX: 0,
                  maxX: 6,
                  minY: 50,
                  maxY: 200,
                  gridData: FlGridData(show: true),
                  borderData: FlBorderData(
                    show: true,
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, _) {
                          switch (value.toInt()) {
                            case 0:
                              return const Text('Oct 1');
                            case 1:
                              return const Text('Oct 2');
                            case 2:
                              return const Text('Oct 3');
                            case 3:
                              return const Text('Oct 4');
                            case 4:
                              return const Text('Oct 5');
                            case 5:
                              return const Text('Oct 6');
                          }
                          return const Text('');
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: true),
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      isCurved: true,
                      color: Colors.blue,
                      barWidth: 3,
                      dotData: FlDotData(show: true),
                      spots: const [
                        FlSpot(0, 120),
                        FlSpot(1, 130),
                        FlSpot(2, 100),
                        FlSpot(3, 175),
                        FlSpot(4, 95),
                        FlSpot(5, 135),
                        FlSpot(6, 110),
                      ],
                    ),
                  ],
                  // Threshold lines
                  extraLinesData: ExtraLinesData(horizontalLines: [
                    HorizontalLine(y: 70, color: Colors.red, dashArray: [5, 5]),
                    HorizontalLine(y: 140, color: Colors.green, dashArray: [5, 5]),
                    HorizontalLine(y: 180, color: Colors.orange, dashArray: [5, 5]),
                  ]),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Legend
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                _Legend(color: Colors.green, text: 'Good (70–140)'),
                SizedBox(width: 10),
                _Legend(color: Colors.orange, text: 'Warning (140–180)'),
                SizedBox(width: 10),
                _Legend(color: Colors.red, text: 'Alert (<70 or >180)'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required String value,
    required String unit,
    required Color color,
    required Color valueColor,
  }) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
                color: valueColor, fontSize: 26, fontWeight: FontWeight.bold),
          ),
          Text(unit, style: const TextStyle(color: Colors.black54, fontSize: 12)),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  final Color color;
  final String text;
  const _Legend({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(radius: 6, backgroundColor: color),
        const SizedBox(width: 4),
        Text(text, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
