import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../constants/app_theme.dart';
import '../../widgets/section_banner.dart';

class SystemAnalyticsScreen extends StatelessWidget {
  const SystemAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('System Analytics', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface, fontSize: 22, letterSpacing: -0.5)),
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: Theme.of(context).colorScheme.onSurface),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionBanner(
              title: "System Intelligence",
              subtitle: "Monitor university performance, enrollment trends, and operational efficiency through real-time data visualization and predictive analytics.",
              icon: Icons.auto_graph_rounded,
              color: AppTheme.primaryColor,
            ),
            const SizedBox(height: 32),

            // ── Enrollment Distribution ──────────
            Text('📊 ENROLLMENT BY DEPARTMENT', 
              style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4), fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
            const SizedBox(height: 16),
            Container(
              height: 280,
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(36),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 20, offset: const Offset(0, 8))],
                border: Border.all(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.03)),
              ),
              child: PieChart(
                PieChartData(
                  sections: [
                    PieChartSectionData(value: 35, title: 'CS\n35%', color: AppTheme.primaryColor, radius: 70, titleStyle: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w900)),
                    PieChartSectionData(value: 28, title: 'IT\n28%', color: AppTheme.successGreen, radius: 70, titleStyle: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w900)),
                    PieChartSectionData(value: 22, title: 'ECE\n22%', color: AppTheme.accentGold, radius: 70, titleStyle: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w900)),
                    PieChartSectionData(value: 15, title: 'ME\n15%', color: AppTheme.deepPurple, radius: 70, titleStyle: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w900)),
                  ],
                  sectionsSpace: 4,
                  centerSpaceRadius: 45,
                ),
              ),
            ),
            const SizedBox(height: 40),

            // ── Performance Trends ───────────────
            Text('📈 PERFORMANCE TRENDS', 
              style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4), fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
            const SizedBox(height: 16),
            Container(
              height: 260,
              padding: const EdgeInsets.fromLTRB(10, 28, 28, 10),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(36),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 20, offset: const Offset(0, 8))],
                border: Border.all(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.03)),
              ),
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: true, drawVerticalLine: false, getDrawingHorizontalLine: (value) => FlLine(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.05), strokeWidth: 1)),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 35, getTitlesWidget: (val, _) => Text(val.toInt().toString(), style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.2), fontSize: 10, fontWeight: FontWeight.bold)))),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 35,
                        getTitlesWidget: (value, meta) {
                          const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];
                          final idx = value.toInt();
                          if (idx >= 0 && idx < months.length) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: Text(months[idx], style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.3), fontSize: 10, fontWeight: FontWeight.w900)),
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    _buildLineData(const [FlSpot(0, 75), FlSpot(1, 78), FlSpot(2, 77), FlSpot(3, 80), FlSpot(4, 82), FlSpot(5, 85)], AppTheme.primaryColor),
                    _buildLineData(const [FlSpot(0, 70), FlSpot(1, 72), FlSpot(2, 74), FlSpot(3, 76), FlSpot(4, 78), FlSpot(5, 80)], AppTheme.successGreen),
                  ],
                  minY: 60,
                  maxY: 100,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _legend('Attendance', AppTheme.primaryColor),
                const SizedBox(width: 32),
                _legend('Marks', AppTheme.successGreen),
              ],
            ),
            const SizedBox(height: 48),

            // ── Key Metrics ──────────────────────
            Text('📋 KEY SYSTEM METRICS', 
              style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4), fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
            const SizedBox(height: 20),
            _metricCard(context, 'Active Users', '1,245', Icons.people_rounded, AppTheme.primaryColor),
            _metricCard(context, 'Badges Awarded', '3,892', Icons.military_tech_rounded, AppTheme.accentGold),
            _metricCard(context, 'Events Conducted', '42', Icons.event_available_rounded, AppTheme.successGreen),
            _metricCard(context, 'Avg Attendance', '81.2%', Icons.calendar_today_rounded, AppTheme.deepPurple),
            _metricCard(context, 'Low Attendance Alerts', '89', Icons.warning_amber_rounded, AppTheme.dangerRed),
            const SizedBox(height: 64),
          ],
        ),
      ),
    );
  }

  LineChartBarData _buildLineData(List<FlSpot> spots, Color color) {
    return LineChartBarData(
      spots: spots,
      isCurved: true,
      color: color,
      barWidth: 5,
      isStrokeCapRound: true,
      dotData: FlDotData(show: true, getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(radius: 5, color: Colors.white, strokeWidth: 3, strokeColor: color)),
      belowBarData: BarAreaData(show: true, gradient: LinearGradient(colors: [color.withValues(alpha: 0.15), color.withValues(alpha: 0.0)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
    );
  }

  Widget _legend(String label, Color color) {
    return Row(
      children: [
        Container(width: 14, height: 14, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(6))),
        const SizedBox(width: 10),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 0.5)),
      ],
    );
  }

  Widget _metricCard(BuildContext context, String label, String value, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10)],
        border: Border.all(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.02)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(18)),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(width: 20),
          Expanded(child: Text(label, style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold, fontSize: 15))),
          Text(value, style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 19)),
        ],
      ),
    );
  }
}
