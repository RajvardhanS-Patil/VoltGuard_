import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/color_tokens.dart';

class TheftImpactCharts extends StatelessWidget {
  const TheftImpactCharts({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: VGColors.surface1,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: VGColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'THEFT IMPACT ANALYSIS',
            style: TextStyle(color: VGColors.textSecondary, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1.5),
          ),
          const SizedBox(height: 32),
          LayoutBuilder(
            builder: (context, constraints) {
              final isDesktop = constraints.maxWidth > 800;
              return isDesktop 
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _buildPieChart('Loss by Colony Zone', _getZoneData())),
                        const SizedBox(width: 32),
                        Expanded(child: _buildBarChart('Loss by Incident Type', _getIncidentData())),
                      ],
                    )
                  : Column(
                      children: [
                        _buildPieChart('Loss by Colony Zone', _getZoneData()),
                        const SizedBox(height: 32),
                        _buildBarChart('Loss by Incident Type', _getIncidentData()),
                      ],
                    );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPieChart(String title, List<PieChartSectionData> data) {
    return Column(
      children: [
        Text(title, style: const TextStyle(color: VGColors.textPrimary, fontSize: 14)),
        const SizedBox(height: 24),
        SizedBox(
          height: 200,
          child: PieChart(
            PieChartData(
              sectionsSpace: 2,
              centerSpaceRadius: 40,
              sections: data,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBarChart(String title, List<BarChartGroupData> data) {
    return Column(
      children: [
        Text(title, style: const TextStyle(color: VGColors.textPrimary, fontSize: 14)),
        const SizedBox(height: 24),
        SizedBox(
          height: 200,
          child: BarChart(
            BarChartData(
              alignment: BarChartAlignment.spaceAround,
              maxY: 20000,
              barTouchData: BarTouchData(enabled: false),
              titlesData: FlTitlesData(
                show: true,
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      const titles = ['Bypass', 'Tamper', 'Hooking', 'Meter Stop'];
                      if (value.toInt() >= 0 && value.toInt() < titles.length) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Text(titles[value.toInt()], style: const TextStyle(color: VGColors.textTertiary, fontSize: 10)),
                        );
                      }
                      return const SizedBox();
                    },
                  ),
                ),
                leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              borderData: FlBorderData(show: false),
              gridData: const FlGridData(show: false),
              barGroups: data,
            ),
          ),
        ),
      ],
    );
  }

  List<PieChartSectionData> _getZoneData() {
    return [
      PieChartSectionData(color: VGColors.danger, value: 45, title: 'Zone C\n45%', radius: 60, titleStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
      PieChartSectionData(color: VGColors.warning, value: 25, title: 'Zone A\n25%', radius: 50, titleStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
      PieChartSectionData(color: VGColors.info, value: 20, title: 'Zone B\n20%', radius: 45, titleStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
      PieChartSectionData(color: VGColors.textTertiary, value: 10, title: 'Other\n10%', radius: 40, titleStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
    ];
  }

  List<BarChartGroupData> _getIncidentData() {
    return [
      BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 18500, color: VGColors.danger, width: 16, borderRadius: BorderRadius.circular(4))]),
      BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 12400, color: VGColors.warning, width: 16, borderRadius: BorderRadius.circular(4))]),
      BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 8200, color: VGColors.accent, width: 16, borderRadius: BorderRadius.circular(4))]),
      BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 3100, color: VGColors.info, width: 16, borderRadius: BorderRadius.circular(4))]),
    ];
  }
}
