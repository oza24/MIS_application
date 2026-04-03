import 'package:flutter/material.dart';
import '../../constants/app_theme.dart';
import '../../services/mock_data_service.dart';
import '../../services/auth_service.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/badge_widget.dart';

class FacultyDashboard extends StatelessWidget {
  const FacultyDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final user = AuthService.currentUser;
    final badges = MockDataService.getFacultyBadges();
    final students = MockDataService.getMockStudents();

    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(
        title: Text('Hi, ${user?.name.split(' ').last ?? 'Faculty'} 👨‍🏫'),
      ),
      drawer: _buildDrawer(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Overview Card ────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: AppTheme.greenGradient),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: AppTheme.greenGradient[0].withValues(alpha: 0.3), blurRadius: 15, offset: const Offset(0, 8))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Faculty Dashboard', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text('${user?.name ?? "Faculty"}', style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text('Department: ${user?.department ?? "CS"}', style: const TextStyle(color: Colors.white60, fontSize: 13)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ── Stats ────────────────────────────
            Row(
              children: [
                Expanded(child: StatCard(label: 'Total Students', value: '${students.length * 6}', icon: Icons.people, color: AppTheme.primaryColor)),
                const SizedBox(width: 10),
                Expanded(child: StatCard(label: 'Avg Attendance', value: '81%', icon: Icons.calendar_today, color: AppTheme.successGreen)),
                const SizedBox(width: 10),
                Expanded(child: StatCard(label: 'Performance', value: '78%', icon: Icons.trending_up, color: AppTheme.accentGold)),
              ],
            ),
            const SizedBox(height: 20),

            // ── Today's Schedule ─────────────────
            const Text('📅 Today\'s Lectures', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ..._buildSchedule(),
            const SizedBox(height: 20),

            // ── Faculty Badges ───────────────────
            const Text('🏅 Your Badges', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: badges.length,
                itemBuilder: (context, index) => BadgeWidget(badge: badges[index]),
              ),
            ),
            const SizedBox(height: 20),

            // ── Recent Attendance ────────────────
            const Text('📊 Recent Attendance', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...students.take(5).map((s) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.surfaceCard,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.3),
                    child: Text(s.name[0], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Text(s.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600))),
                  Text('${s.attendancePercent.toInt()}%',
                      style: TextStyle(
                        color: s.attendancePercent >= 75 ? AppTheme.successGreen : AppTheme.dangerRed,
                        fontWeight: FontWeight.bold,
                      )),
                ],
              ),
            )),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildSchedule() {
    final lectures = [
      {'time': '9:00 AM', 'subject': 'Data Structures', 'class': 'CS-A', 'room': 'Room 301'},
      {'time': '11:00 AM', 'subject': 'Algorithms', 'class': 'CS-B', 'room': 'Room 205'},
      {'time': '2:00 PM', 'subject': 'Data Structures Lab', 'class': 'CS-A', 'room': 'Lab 102'},
    ];

    return lectures.map((l) => Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surfaceCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(l['time']!, style: const TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l['subject']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14)),
                Text('${l['class']} · ${l['room']}', style: const TextStyle(color: Colors.white54, fontSize: 12)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.successGreen.withValues(alpha: 0.2),
              foregroundColor: AppTheme.successGreen,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Take Attendance', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    )).toList();
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: AppTheme.greenGradient),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white.withValues(alpha: 0.3),
                  child: const Icon(Icons.person, color: Colors.white, size: 30),
                ),
                const SizedBox(height: 10),
                Text(AuthService.currentUser?.name ?? 'Faculty',
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                Text('Faculty · Computer Science',
                    style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 13)),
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
            leading: const Icon(Icons.check_circle_outline, color: Colors.white54),
            title: const Text('Mark Attendance', style: TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/faculty/attendance');
            },
          ),
          ListTile(
            leading: const Icon(Icons.upload_file, color: Colors.white54),
            title: const Text('Upload Marks', style: TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/faculty/marks');
            },
          ),
          ListTile(
            leading: const Icon(Icons.military_tech, color: Colors.white54),
            title: const Text('Badges', style: TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/faculty/badges');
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
