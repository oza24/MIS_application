import 'package:flutter/material.dart';
import '../../constants/app_theme.dart';
import '../../services/mock_data_service.dart';
import '../../services/auth_service.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/badge_widget.dart';
import '../../widgets/section_banner.dart';
import '../../models/task_item.dart';

class StaffDashboard extends StatelessWidget {
  const StaffDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockDataService.currentUser;
    final tasks = MockDataService.getMockTasks();
    final badges = MockDataService.getStaffBadges();

    final completedTasks = tasks.where((t) => t.status == TaskStatus.completed).length;
    final pendingTasks = tasks.where((t) => t.status == TaskStatus.pending).length;
    final efficiency = tasks.isEmpty ? 0 : ((completedTasks / tasks.length) * 100).toInt();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('Staff Dashboard', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface, fontSize: 20, letterSpacing: -0.5)),
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: Theme.of(context).colorScheme.onSurface),
      ),
      drawer: _buildDrawer(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Premium Staff Header ──
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.accentGold, Colors.orange.shade700],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(36),
                boxShadow: [
                  BoxShadow(color: AppTheme.accentGold.withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 10))
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 60, height: 60,
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle),
                    child: const Icon(Icons.settings_suggest_rounded, color: Colors.white, size: 30),
                  ),
                  const SizedBox(height: 20),
                  Text('Hi, ${user.name.split(' ').first} 👋', 
                    style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: -1)),
                  const SizedBox(height: 4),
                  Text('OPERATIONS MANAGER', 
                    style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2)),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // ── Mission Banner ───────────────────
            SectionBanner(
              title: "Unified Portal Excellence",
              subtitle: "Operational efficiency starts here. This hub allows you to manage academic records and university administration.",
              icon: Icons.hub_rounded,
              color: AppTheme.accentGold,
            ),
            const SizedBox(height: 32),

            // ── Stats Row ────────────────────────────
            Row(
              children: [
                Expanded(child: StatCard(label: 'Completed', value: '$completedTasks', icon: Icons.check_circle_rounded, color: AppTheme.successGreen)),
                const SizedBox(width: 12),
                Expanded(child: StatCard(label: 'Pending', value: '$pendingTasks', icon: Icons.hourglass_empty_rounded, color: Colors.orange)),
                const SizedBox(width: 12),
                Expanded(child: StatCard(label: 'Efficiency', value: '$efficiency%', icon: Icons.speed_rounded, color: AppTheme.accentGold)),
              ],
            ),
            const SizedBox(height: 40),

            // ── Quick Actions Grid ─────────────────
            Text('⚡ OPERATIONAL ACTIONS', style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 2)),
            const SizedBox(height: 20),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.5,
              children: [
                _buildQuickAction(context, 'TASK\nMGMT', Icons.task_alt_rounded, AppTheme.successGreen, '/staff/tasks'),
                _buildQuickAction(context, 'BADGE\nREPOSITORY', Icons.military_tech_rounded, AppTheme.accentGold, '/staff/badges'),
              ],
            ),
            const SizedBox(height: 40),

            // ── Recent Tasks ─────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('📋 RECENT ASSIGNMENTS', style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 2)),
                TextButton(onPressed: () => Navigator.pushNamed(context, '/staff/tasks'), child: const Text('VIEW ALL', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 11))),
              ],
            ),
            const SizedBox(height: 12),
            ...tasks.take(4).map((task) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10)],
                border: Border.all(color: task.statusColor.withValues(alpha: 0.1)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: task.statusColor.withValues(alpha: 0.1), shape: BoxShape.circle),
                    child: Icon(task.statusIcon, color: task.statusColor, size: 22),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(task.title, style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold, fontSize: 15)),
                        Text(task.description, style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4), fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(color: task.statusColor.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
                    child: Text(task.statusLabel, style: TextStyle(color: task.statusColor, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            )),
            const SizedBox(height: 40),

            // ── Staff Badges ─────────────────────
            Text('🏅 OPERATIONAL MILESTONES', style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 2)),
            const SizedBox(height: 20),
            SizedBox(
              height: 140,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: badges.length,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: BadgeWidget(badge: badges[index]),
                ),
              ),
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAction(BuildContext context, String title, IconData icon, Color color, String route) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, route),
      borderRadius: BorderRadius.circular(24),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: color.withValues(alpha: 0.05), blurRadius: 15, offset: const Offset(0, 5))],
          border: Border.all(color: color.withValues(alpha: 0.05)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 12),
            Text(title, textAlign: TextAlign.center, style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold, fontSize: 10, letterSpacing: 1)),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(gradient: LinearGradient(colors: AppTheme.goldGradient)),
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
                    child: const Icon(Icons.work_rounded, color: Colors.white, size: 30),
                  ),
                ),
                const SizedBox(height: 16),
                Text('Staff Portal', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
                Text('NON-TEACHING OPERATIONS', style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2)),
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
            leading: Icon(Icons.task_rounded, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6)),
            title: Text('Tasks', style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.w500)),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/staff/tasks');
            },
          ),
          ListTile(
            leading: Icon(Icons.military_tech_rounded, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6)),
            title: Text('Badges', style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.w500)),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/staff/badges');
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
