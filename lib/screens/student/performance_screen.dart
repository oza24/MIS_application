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
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Performance Analytics', style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Premium Score Card ───────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(36),
                boxShadow: [
                  BoxShadow(color: AppTheme.primaryColor.withValues(alpha: 0.3), blurRadius: 30, offset: const Offset(0, 15)),
                ],
              ),
              child: Column(
                children: [
                  Text('OVERALL PERFORMANCE', 
                    style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2)),
                  const SizedBox(height: 32),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 160,
                        height: 160,
                        child: CircularProgressIndicator(
                          value: overallScore / 100,
                          strokeWidth: 16,
                          backgroundColor: Colors.white.withValues(alpha: 0.1),
                          valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                          strokeCap: StrokeCap.round,
                        ),
                      ),
                      Column(
                        children: [
                          Text(overallScore.toStringAsFixed(1),
                              style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.bold, height: 1)),
                          Text('MASTERY', style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 48),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _vibrantScoreComp('ATTENDANCE', user.attendancePercent, Icons.calendar_today_rounded),
                      _vibrantScoreComp('GRADES', user.marksPercent, Icons.auto_graph_rounded),
                      _vibrantScoreComp('PRESTIGE', user.activitiesPercent, Icons.emoji_events_rounded),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // ── Insight ──────────────────────────
            InsightCard(message: suggestion),
            SizedBox(height: 30),

            // ── Attendance Trend ──────────────────
            _buildChartSection(
              context,
              title: '📊 Attendance Trend',
              color: AppTheme.successGreen,
              data: attendanceTrend,
              labels: labels,
              minY: 60,
              maxY: 100,
            ),
            SizedBox(height: 30),

            // ── Marks Trend ──────────────────────
            _buildChartSection(
              context,
              title: '📈 Marks Trend',
              color: AppTheme.primaryColor,
              data: marksTrend,
              labels: labels,
              minY: 40,
              maxY: 100,
            ),
            SizedBox(height: 30),

            // ── Low Attendance Subjects ───────────
            if (lowSubjects.isNotEmpty) ...[
              Text('🚨 Low Attendance Subjects',
                  style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 16),
              ...lowSubjects.map((s) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: AttendanceAlertCard(subject: s),
              )),
            ],
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildChartSection(BuildContext context,
      {required String title, required Color color, required List<double> data, required List<String> labels, required double minY, required double maxY}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 16),
        Container(
          height: 240,
          padding: const EdgeInsets.fromLTRB(10, 24, 24, 10),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 15, offset: const Offset(0, 5))],
          ),
          child: LineChart(
            LineChartData(
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                getDrawingHorizontalLine: (value) => FlLine(color: Colors.black.withValues(alpha: 0.05), strokeWidth: 1),
              ),
              titlesData: FlTitlesData(
                leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 30, getTitlesWidget: (val, _) => Text(val.toInt().toString(), style: TextStyle(color: Colors.grey, fontSize: 10)))),
                rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 30,
                    getTitlesWidget: (value, meta) {
                      final idx = value.toInt();
                      if (idx >= 0 && idx < labels.length && idx % 2 == 0) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Text(labels[idx], style: TextStyle(color: Colors.grey, fontSize: 10)),
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ),
              borderData: FlBorderData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: data.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value)).toList(),
                  isCurved: true,
                  color: color,
                  barWidth: 4,
                  isStrokeCapRound: true,
                  dotData: FlDotData(
                    show: true,
                    getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(radius: 4, color: Colors.white, strokeWidth: 3, strokeColor: color),
                  ),
                  belowBarData: BarAreaData(
                    show: true,
                    gradient: LinearGradient(
                      colors: [color.withValues(alpha: 0.2), color.withValues(alpha: 0.0)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ],
              minY: minY,
              maxY: maxY,
            ),
          ),
        ),
      ],
    );
  }

  Widget _vibrantScoreComp(String label, double value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white.withValues(alpha: 0.7), size: 20),
        const SizedBox(height: 8),
        Text('${value.toInt()}%',
            style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
      ],
    );
  }
}
