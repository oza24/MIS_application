import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../constants/app_theme.dart';
import '../../services/mock_data_service.dart';
import '../../utils/score_calculator.dart';
import '../../widgets/insight_card.dart';
import '../../widgets/attendance_alert_card.dart';

class PerformanceScreen extends StatelessWidget {
  const PerformanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockDataService.currentUser;
    final attendanceTrend = MockDataService.getAttendanceTrend();
    final marksTrend = MockDataService.getMarksTrend();
    final labels = MockDataService.getTrendLabels();
    final lowSubjects = MockDataService.getLowAttendanceSubjects();
    final overallScore = ScoreCalculator.calculateOverallScore(
      attendance: user.attendancePercent,
      marks: user.marksPercent,
      activities: user.activitiesPercent,
    );
    final suggestion = ScoreCalculator.getImprovementSuggestion(
      user.attendancePercent,
      user.marksPercent,
      user.activitiesPercent,
    );

    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(title: const Text('Performance')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Score Breakdown ───────────────────
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: AppTheme.primaryGradient),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Text('Overall Score', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text(
                    overallScore.toStringAsFixed(1),
                    style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _scoreComponent('Attendance', user.attendancePercent, '40%', AppTheme.successGreen),
                      _scoreComponent('Marks', user.marksPercent, '40%', AppTheme.primaryColor),
                      _scoreComponent('Activities', user.activitiesPercent, '20%', AppTheme.accentGold),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // ── Formula Card ─────────────────────
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.surfaceCard,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white10),
              ),
              child: Row(
                children: [
                  const Icon(Icons.functions, color: AppTheme.accentGold, size: 20),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Score = (Attendance × 40%) + (Marks × 40%) + (Activities × 20%)',
                      style: TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ── Insight ──────────────────────────
            InsightCard(message: suggestion),
            const SizedBox(height: 20),

            // ── Attendance Trend ──────────────────
            const Text('📊 Attendance Trend',
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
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
                          final idx = value.toInt();
                          if (idx >= 0 && idx < labels.length && idx % 2 == 0) {
                            return Text(labels[idx],
                                style: const TextStyle(color: Colors.white38, fontSize: 10));
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: attendanceTrend
                          .asMap()
                          .entries
                          .map((e) => FlSpot(e.key.toDouble(), e.value))
                          .toList(),
                      isCurved: true,
                      color: AppTheme.successGreen,
                      barWidth: 3,
                      dotData: FlDotData(show: false),
                      belowBarData: BarAreaData(
                        show: true,
                        color: AppTheme.successGreen.withValues(alpha: 0.1),
                      ),
                    ),
                  ],
                  minY: 50,
                  maxY: 100,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // ── Marks Trend ──────────────────────
            const Text('📈 Marks Trend',
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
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
                          final idx = value.toInt();
                          if (idx >= 0 && idx < labels.length && idx % 2 == 0) {
                            return Text(labels[idx],
                                style: const TextStyle(color: Colors.white38, fontSize: 10));
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: marksTrend
                          .asMap()
                          .entries
                          .map((e) => FlSpot(e.key.toDouble(), e.value))
                          .toList(),
                      isCurved: true,
                      color: AppTheme.primaryColor,
                      barWidth: 3,
                      dotData: FlDotData(show: false),
                      belowBarData: BarAreaData(
                        show: true,
                        color: AppTheme.primaryColor.withValues(alpha: 0.1),
                      ),
                    ),
                  ],
                  minY: 50,
                  maxY: 100,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // ── Low Attendance Subjects ───────────
            if (lowSubjects.isNotEmpty) ...[
              const Text('🚨 Low Attendance Subjects',
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ...lowSubjects.map((s) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: AttendanceAlertCard(subject: s),
              )),
            ],
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _scoreComponent(String label, double value, String weight, Color color) {
    return Column(
      children: [
        Text('${value.toInt()}%',
            style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 11)),
        Text('× $weight', style: TextStyle(color: Colors.white38, fontSize: 10)),
      ],
    );
  }
}
