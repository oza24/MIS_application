import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../constants/app_theme.dart';
import '../../services/mock_data_service.dart';
import '../../services/auth_service.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/section_banner.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockDataService.currentUser;
    final students = MockDataService.getMockStudents();
    final classLeaderboard = MockDataService.getMockClassLeaderboard();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('Admin Control Center', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface, fontSize: 20, letterSpacing: -0.5)),
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: Theme.of(context).colorScheme.onSurface),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/admin/analytics'),
            icon: Icon(Icons.pie_chart_rounded, color: AppTheme.primaryColor),
          ),
          const SizedBox(width: 8),
        ],
      ),
      drawer: _buildDrawer(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Premium Admin Header ──
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.deepPurple, AppTheme.primaryColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(36),
                boxShadow: [
                  BoxShadow(color: AppTheme.deepPurple.withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 10))
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 60, height: 60,
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle),
                    child: const Icon(Icons.admin_panel_settings_rounded, color: Colors.white, size: 30),
                  ),
                  const SizedBox(height: 20),
                  Text('Hi, ${user.name.split(' ').first} 👋', 
                    style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: -1)),
                  const SizedBox(height: 4),
                  Text('SYSTEM COMMANDER', 
                    style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2)),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // ── Mission Banner ───────────────────
            SectionBanner(
              title: "SUPREME CAMPUS OVERSIGHT",
              subtitle: "Master the administrative landscape. This command center provides absolute control over user identities and system health.",
              icon: Icons.security_rounded,
              color: AppTheme.deepPurple,
            ),
            const SizedBox(height: 32),

            // ── Quick Stats Row ────────────────────────────
            Row(
                    children: [
                      Expanded(child: StatCard(label: 'Students', value: '${students.length * 30}', icon: Icons.people_outline_rounded, color: AppTheme.primaryColor)),
                      const SizedBox(width: 16),
                      Expanded(child: StatCard(label: 'Avg Score', value: '82%', icon: Icons.trending_up_rounded, color: AppTheme.successGreen)),
                      const SizedBox(width: 16),
                      Expanded(child: StatCard(label: 'Top Class', value: 'CS-A', icon: Icons.emoji_events_rounded, color: AppTheme.accentGold)),
                    ],
                  ),
                  const SizedBox(height: 40),

                  // ── Quick Actions Grid ─────────────────
                  Text('⚡ CRITICAL ACTIONS', style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 2)),
                  const SizedBox(height: 20),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.4,
                    children: [
                      _buildQuickAction(context, 'MANAGE\nUSERS', Icons.manage_accounts_rounded, AppTheme.primaryColor, '/admin/users'),
                      _buildQuickAction(context, 'SYSTEM\nANALYTICS', Icons.analytics_rounded, AppTheme.deepPurple, '/admin/analytics'),
                    ],
                  ),
                  const SizedBox(height: 40),

                  // ── Analytics Chart ──────────────────
                  Text('📊 PERFORMANCE OVERVIEW', style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 2)),
                  const SizedBox(height: 20),
                  Container(
                    height: 260,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 20)],
                      border: Border.all(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.05)),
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
                          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                const labels = ['CS', 'IT', 'ECE', 'ME'];
                                if (value.toInt() < labels.length) {
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 8.0),
                                    child: Text(labels[value.toInt()],
                                        style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4), fontSize: 10, fontWeight: FontWeight.bold)),
                                  );
                                }
                                return const SizedBox.shrink();
                              },
                            ),
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        gridData: const FlGridData(show: false),
                        barTouchData: BarTouchData(enabled: false),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),

                  // ── Class Leaderboard ────────────────
                  Text('🏆 INSTITUTIONAL RANKINGS', style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 2)),
                  const SizedBox(height: 20),
                  ...classLeaderboard.map((cls) => Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10)],
                      border: Border.all(color: cls.rank == 1 ? AppTheme.accentGold.withValues(alpha: 0.3) : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.05), width: cls.rank == 1 ? 1.5 : 1),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44, height: 44,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: cls.rank <= 3
                                ? [AppTheme.goldColor, AppTheme.silverColor, AppTheme.bronzeColor][cls.rank - 1].withValues(alpha: 0.15)
                                : Theme.of(context).scaffoldBackgroundColor,
                          ),
                          child: Center(
                            child: Text('#${cls.rank}',
                                style: TextStyle(
                                  color: cls.rank <= 3
                                      ? [AppTheme.goldColor, AppTheme.silverColor, AppTheme.bronzeColor][cls.rank - 1]
                                      : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4),
                                  fontWeight: FontWeight.w900, fontSize: 15,
                                )),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(cls.className, style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: -0.2)),
                              Text('${cls.studentCount} active records', style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5), fontSize: 12, fontWeight: FontWeight.w500)),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: AppTheme.accentGold.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text('${cls.avgPerformance.toStringAsFixed(1)}%',
                              style: const TextStyle(color: AppTheme.accentGold, fontWeight: FontWeight.w900, fontSize: 14)),
                        ),
                      ],
                    ),
                  )),
                  const SizedBox(height: 48),
                ],
              ),
            ),
    );
  }

  Widget _buildQuickAction(BuildContext context, String title, IconData icon, Color color, String route) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, route),
      borderRadius: BorderRadius.circular(28),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(color: color.withValues(alpha: 0.1), blurRadius: 15, offset: const Offset(0, 5)),
          ],
          border: Border.all(color: color.withValues(alpha: 0.1), width: 1.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 36),
            const SizedBox(height: 12),
            Text(title, textAlign: TextAlign.center, style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold, fontSize: 11, letterSpacing: 1)),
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
          width: 32,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
        ),
      ],
    );
  }

  Widget _buildDrawer(BuildContext context) {
    final user = MockDataService.currentUser;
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
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle),
                  child: CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white.withValues(alpha: 0.1),
                    child: const Icon(Icons.admin_panel_settings_rounded, color: Colors.white, size: 30),
                  ),
                ),
                const SizedBox(height: 16),
                Text('Hi, ${user.name.split(' ').first} 👋', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
                Text('SYSTEM ADMINISTRATION', style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 2)),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.dashboard_rounded, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6)),
            title: Text('Dashboard', style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold)),
            selected: true,
            selectedTileColor: AppTheme.primaryColor.withValues(alpha: 0.1),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: Icon(Icons.people_alt_rounded, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6)),
            title: Text('Manage Users', style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.w500)),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/admin/users');
            },
          ),
          ListTile(
            leading: Icon(Icons.analytics_rounded, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6)),
            title: Text('System Analytics', style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.w500)),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/admin/analytics');
            },
          ),
          const Divider(height: 40),
          ListTile(
            leading: const Icon(Icons.logout_rounded, color: Colors.redAccent),
            title: const Text('Logout', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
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
