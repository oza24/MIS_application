import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../constants/app_theme.dart';
import '../../services/mock_data_service.dart';
import '../../services/auth_service.dart';
import '../../widgets/stat_card.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final students = MockDataService.getMockStudents();
    final classLeaderboard = MockDataService.getMockClassLeaderboard();

    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(title: const Text('Admin Dashboard 🛠')),
      drawer: _buildDrawer(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Overview ─────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: AppTheme.purpleGradient),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('System Overview', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  SizedBox(height: 4),
                  Text('CampusQuest Admin', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(child: StatCard(label: 'Total Students', value: '${students.length * 30}', icon: Icons.people, color: AppTheme.primaryColor)),
                const SizedBox(width: 10),
                Expanded(child: StatCard(label: 'Avg Performance', value: '82%', icon: Icons.trending_up, color: AppTheme.successGreen)),
                const SizedBox(width: 10),
                Expanded(child: StatCard(label: 'Top Class', value: 'CS-A', icon: Icons.emoji_events, color: AppTheme.accentGold)),
              ],
            ),
            const SizedBox(height: 20),

            // ── Analytics Chart ──────────────────
            const Text('📊 Department Performance',
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Container(
              height: 220,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.surfaceCard,
                borderRadius: BorderRadius.circular(16),
              ),
              child: BarChart(
                BarChartData(
                  barGroups: [
                    _makeBarGroup(0, 88, AppTheme.primaryColor),
                    _makeBarGroup(1, 82, AppTheme.successGreen),
                    _makeBarGroup(2, 79, AppTheme.accentGold),
                    _makeBarGroup(3, 75, AppTheme.deepPurple),
                  ],
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const labels = ['CS', 'IT', 'ECE', 'ME'];
                          if (value.toInt() < labels.length) {
                            return Text(labels[value.toInt()],
                                style: const TextStyle(color: Colors.white54, fontSize: 12));
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  gridData: FlGridData(show: false),
                  barTouchData: BarTouchData(enabled: false),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // ── Class Leaderboard ────────────────
            const Text('🏆 Class Leaderboard',
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...classLeaderboard.map((cls) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.surfaceCard,
                borderRadius: BorderRadius.circular(14),
                border: cls.rank == 1 ? Border.all(color: AppTheme.accentGold.withValues(alpha: 0.4)) : null,
              ),
              child: Row(
                children: [
                  Container(
                    width: 36, height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: cls.rank <= 3
                          ? [AppTheme.goldColor, AppTheme.silverColor, AppTheme.bronzeColor][cls.rank - 1].withValues(alpha: 0.2)
                          : Colors.white10,
                    ),
                    child: Center(
                      child: Text('#${cls.rank}',
                          style: TextStyle(
                            color: cls.rank <= 3
                                ? [AppTheme.goldColor, AppTheme.silverColor, AppTheme.bronzeColor][cls.rank - 1]
                                : Colors.white54,
                            fontWeight: FontWeight.bold, fontSize: 13,
                          )),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(cls.className, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        Text('${cls.studentCount} students', style: const TextStyle(color: Colors.white54, fontSize: 12)),
                      ],
                    ),
                  ),
                  Text('${cls.avgPerformance.toStringAsFixed(1)}%',
                      style: const TextStyle(color: AppTheme.accentGold, fontWeight: FontWeight.bold)),
                ],
              ),
            )),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _makeBarGroup(int x, double value, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: value,
          color: color,
          width: 28,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
        ),
      ],
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(gradient: LinearGradient(colors: AppTheme.purpleGradient)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white.withValues(alpha: 0.3),
                  child: const Icon(Icons.admin_panel_settings, color: Colors.white, size: 30),
                ),
                const SizedBox(height: 10),
                const Text('Admin', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                Text('System Administration', style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 13)),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.dashboard, color: Colors.white54),
            title: const Text('Dashboard', style: TextStyle(color: Colors.white)),
            selected: true,
            selectedTileColor: AppTheme.primaryColor.withValues(alpha: 0.1),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.people, color: Colors.white54),
            title: const Text('Manage Users', style: TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/admin/users');
            },
          ),
          ListTile(
            leading: const Icon(Icons.analytics, color: Colors.white54),
            title: const Text('System Analytics', style: TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/admin/analytics');
            },
          ),
          const Divider(color: Colors.white10),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: const Text('Logout', style: TextStyle(color: Colors.redAccent)),
            onTap: () {
              AuthService.logout();
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
    );
  }
}
