import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class ProviderBreakdown extends StatelessWidget {
  final Map<String, dynamic> data;

  const ProviderBreakdown({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return const Center(
        child: Text('No data available'),
      );
    }

    final sections = _createSections();

    return PieChart(
      PieChartData(
        sections: sections,
        centerSpaceRadius: 40,
        sectionsSpace: 2,
      ),
    );
  }

  List<PieChartSectionData> _createSections() {
    final List<Color> colors = [
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.red,
    ];

    final total = data.values.fold<double>(
      0,
      (sum, item) => sum + (item['cost'] ?? 0),
    );

    return data.entries.map((entry) {
      final index = data.keys.toList().indexOf(entry.key);
      final value = entry.value['cost'] ?? 0;
      final percentage = (value / total * 100);

      return PieChartSectionData(
        color: colors[index % colors.length],
        value: value,
        title: '${percentage.toStringAsFixed(1)}%',
        radius: 50,
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();
  }
}