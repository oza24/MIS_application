import 'package:flutter/material.dart';
import '../../constants/app_theme.dart';
import '../../services/mock_data_service.dart';
import '../../services/auth_service.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/badge_widget.dart';
import '../../models/task_item.dart';

class StaffDashboard extends StatelessWidget {
  const StaffDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final user = AuthService.currentUser;
    final tasks = MockDataService.getMockTasks();
    final badges = MockDataService.getStaffBadges();

    final completedTasks = tasks.where((t) => t.status == TaskStatus.completed).length;
    final pendingTasks = tasks.where((t) => t.status == TaskStatus.pending).length;
    final efficiency = tasks.isEmpty ? 0 : ((completedTasks / tasks.length) * 100).toInt();

    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(title: Text('Hi, ${user?.name.split(' ').first ?? 'Staff'} ')),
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
                gradient: LinearGradient(colors: AppTheme.goldGradient),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Staff Dashboard', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text(user?.name ?? 'Staff Member',
                      style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                  Text('Department: ${user?.department ?? "Maintenance"}',
                      style: const TextStyle(color: Colors.white60, fontSize: 13)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ── Stats ────────────────────────────
            Row(
              children: [
                Expanded(child: StatCard(label: 'Completed', value: '$completedTasks', icon: Icons.check_circle, color: AppTheme.successGreen)),
                const SizedBox(width: 10),
                Expanded(child: StatCard(label: 'Pending', value: '$pendingTasks', icon: Icons.hourglass_empty, color: Colors.orange)),
                const SizedBox(width: 10),
                Expanded(child: StatCard(label: 'Efficiency', value: '$efficiency%', icon: Icons.speed, color: AppTheme.accentGold)),
              ],
            ),
            const SizedBox(height: 20),

            // ── Recent Tasks ─────────────────────
            const Text('📋 Recent Tasks',
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...tasks.take(4).map((task) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.surfaceCard,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: task.statusColor.withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: task.statusColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(task.statusIcon, color: task.statusColor, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(task.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14)),
                        Text(task.description, style: const TextStyle(color: Colors.white54, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: task.statusColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(task.statusLabel,
                        style: TextStyle(color: task.statusColor, fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            )),
            const SizedBox(height: 20),

            // ── Staff Badges ─────────────────────
            const Text('🏅 Staff Badges',
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: badges.length,
                itemBuilder: (context, index) => BadgeWidget(badge: badges[index]),
              ),
            ),
            const SizedBox(height: 24),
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
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white.withValues(alpha: 0.3),
                  child: const Icon(Icons.work, color: Colors.white, size: 30),
                ),
                const SizedBox(height: 10),
                Text(AuthService.currentUser?.name ?? 'Staff',
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                Text('Non-Teaching Staff', style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 13)),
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
            leading: const Icon(Icons.task, color: Colors.white54),
            title: const Text('Task Management', style: TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/staff/tasks');
            },
          ),
          ListTile(
            leading: const Icon(Icons.military_tech, color: Colors.white54),
            title: const Text('Badges', style: TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/staff/badges');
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
