import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/color_tokens.dart';

class RiskAnalyticsCharts extends StatelessWidget {
  const RiskAnalyticsCharts({super.key});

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
            'RISK & INCIDENT TRENDS (30 DAYS)',
            style: TextStyle(color: VGColors.textSecondary, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1.5),
          ),
          const SizedBox(height: 32),
          SizedBox(
            height: 250,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: true,
                  horizontalInterval: 20,
                  verticalInterval: 5,
                  getDrawingHorizontalLine: (value) => const FlLine(color: VGColors.borderSubtle, strokeWidth: 1),
                  getDrawingVerticalLine: (value) => const FlLine(color: VGColors.borderSubtle, strokeWidth: 1),
                ),
                titlesData: FlTitlesData(
                  show: true,
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      interval: 5,
                      getTitlesWidget: (value, meta) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Text('Day \${value.toInt()}', style: const TextStyle(color: VGColors.textTertiary, fontSize: 10)),
                        );
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 20,
                      getTitlesWidget: (value, meta) {
                        return Text(value.toInt().toString(), style: const TextStyle(color: VGColors.textTertiary, fontSize: 10));
                      },
                      reservedSize: 42,
                    ),
                  ),
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border.all(color: VGColors.borderSubtle),
                ),
                minX: 0,
                maxX: 30,
                minY: 0,
                maxY: 100,
                lineBarsData: [
                  // Risk Score Trend
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 40), FlSpot(5, 45), FlSpot(10, 60), FlSpot(15, 65), 
                      FlSpot(20, 85), FlSpot(25, 90), FlSpot(30, 95)
                    ],
                    isCurved: true,
                    color: VGColors.danger,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      color: VGColors.danger.withValues(alpha: 0.1),
                    ),
                  ),
                  // Incident Volume Trend
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 10), FlSpot(5, 12), FlSpot(10, 15), FlSpot(15, 20), 
                      FlSpot(20, 35), FlSpot(25, 40), FlSpot(30, 45)
                    ],
                    isCurved: true,
                    color: VGColors.warning,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: false),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 24,
            runSpacing: 12,
            children: [
              _buildLegendItem('Avg Risk Score', VGColors.danger),
              _buildLegendItem('Incident Volume', VGColors.warning),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(color: VGColors.textSecondary, fontSize: 12)),
      ],
    );
  }
}
