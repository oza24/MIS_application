import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../constants/app_theme.dart';

class SystemAnalyticsScreen extends StatelessWidget {
  const SystemAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(title: const Text('System Analytics')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Enrollment Distribution ──────────
            const Text('📊 Enrollment by Department',
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Container(
              height: 220,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.surfaceCard,
                borderRadius: BorderRadius.circular(16),
              ),
              child: PieChart(
                PieChartData(
                  sections: [
                    PieChartSectionData(value: 35, title: 'CS\n35%', color: AppTheme.primaryColor, radius: 55, titleStyle: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                    PieChartSectionData(value: 28, title: 'IT\n28%', color: AppTheme.successGreen, radius: 55, titleStyle: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                    PieChartSectionData(value: 22, title: 'ECE\n22%', color: AppTheme.accentGold, radius: 55, titleStyle: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                    PieChartSectionData(value: 15, title: 'ME\n15%', color: AppTheme.deepPurple, radius: 55, titleStyle: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                  ],
                  sectionsSpace: 3,
                  centerSpaceRadius: 30,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // ── Performance Trends ───────────────
            const Text('📈 Monthly Performance Trend',
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Container(
              height: 200,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.surfaceCard,
                borderRadius: BorderRadius.circular(16),
              ),
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: false),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 22,
                        getTitlesWidget: (value, meta) {
                          const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];
                          final idx = value.toInt();
                          if (idx >= 0 && idx < months.length) {
                            return Text(months[idx], style: const TextStyle(color: Colors.white38, fontSize: 10));
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: const [FlSpot(0, 75), FlSpot(1, 78), FlSpot(2, 77), FlSpot(3, 80), FlSpot(4, 82), FlSpot(5, 85)],
                      isCurved: true,
                      color: AppTheme.primaryColor,
                      barWidth: 3,
                      dotData: FlDotData(show: false),
                      belowBarData: BarAreaData(show: true, color: AppTheme.primaryColor.withValues(alpha: 0.1)),
                    ),
                    LineChartBarData(
                      spots: const [FlSpot(0, 70), FlSpot(1, 72), FlSpot(2, 74), FlSpot(3, 76), FlSpot(4, 78), FlSpot(5, 80)],
                      isCurved: true,
                      color: AppTheme.successGreen,
                      barWidth: 3,
                      dotData: FlDotData(show: false),
                      belowBarData: BarAreaData(show: true, color: AppTheme.successGreen.withValues(alpha: 0.1)),
                    ),
                  ],
                  minY: 60,
                  maxY: 100,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Legend
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _legend('Attendance', AppTheme.primaryColor),
                const SizedBox(width: 24),
                _legend('Marks', AppTheme.successGreen),
              ],
            ),
            const SizedBox(height: 24),

            // ── Key Metrics ──────────────────────
            const Text('📋 Key Metrics',
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _metricRow('Active Users', '1,245', Icons.people, AppTheme.primaryColor),
            _metricRow('Badges Awarded', '3,892', Icons.military_tech, AppTheme.accentGold),
            _metricRow('Events Conducted', '42', Icons.event, AppTheme.successGreen),
            _metricRow('Avg Attendance', '81.2%', Icons.calendar_today, AppTheme.deepPurple),
            _metricRow('Low Attendance Alerts', '89', Icons.warning, AppTheme.dangerRed),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _legend(String label, Color color) {
    return Row(
      children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 12)),
      ],
    );
  }

  Widget _metricRow(String label, String value, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surfaceCard,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(child: Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600))),
          Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }
}
