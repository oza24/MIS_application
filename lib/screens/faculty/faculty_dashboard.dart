import 'package:flutter/material.dart';
import '../../constants/app_theme.dart';
import '../../services/mock_data_service.dart';
import '../../services/auth_service.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/badge_widget.dart';
import '../../widgets/section_banner.dart';

class FacultyDashboard extends StatelessWidget {
  const FacultyDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockDataService.currentUser;
    final badges = MockDataService.getFacultyBadges();
    final students = MockDataService.getMockStudents();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Hi, ${user.name.split(' ').last} 👨‍🏫',
          style: TextStyle(
            fontWeight: FontWeight.bold, 
            color: Theme.of(context).colorScheme.onSurface, 
            fontSize: 20, 
            letterSpacing: -0.5
          ),
        ),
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
            // ── Premium Overview Card ────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.primaryColor, AppTheme.successGreen],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(36),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryColor.withValues(alpha: 0.3), 
                    blurRadius: 30, 
                    offset: const Offset(0, 15)
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 64, height: 64,
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle),
                    child: const Icon(Icons.school_rounded, color: Colors.white, size: 32),
                  ),
                  const SizedBox(height: 24),
                  Text(user.name, style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: -1)),
                  const SizedBox(height: 6),
                  Text('DEPARTMENT OF ${user.department.toUpperCase()}', 
                    style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2)),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // ── Mission Banner ───────────────────
            SectionBanner(
              title: "EMPOWER YOUR STUDENTS",
              subtitle: "This portal is your bridge to academic excellence. Recognise student achievements, monitor real-time progress, and drive the future of learning with gamified engagement.",
              icon: Icons.auto_awesome_rounded,
              color: AppTheme.primaryColor,
            ),
            const SizedBox(height: 32),

            // ── Stats Row ────────────────────────────
            Row(
              children: [
                Expanded(child: StatCard(label: 'Total Students', value: '${students.length * 6}', icon: Icons.people_outline_rounded, color: AppTheme.primaryColor)),
                const SizedBox(width: 16),
                Expanded(child: StatCard(label: 'Avg Attendance', value: '81%', icon: Icons.calendar_today_rounded, color: AppTheme.successGreen)),
                const SizedBox(width: 16),
                Expanded(child: StatCard(label: 'Performance', value: '78%', icon: Icons.trending_up_rounded, color: AppTheme.accentGold)),
              ],
            ),
            const SizedBox(height: 40),

            // ── Quick Actions Grid ─────────────────
            Text('⚡ QUICK MISSIONS', style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 2)),
            const SizedBox(height: 20),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.4,
              children: [
                _buildQuickAction(context, 'MARK\nATTENDANCE', Icons.fact_check_rounded, AppTheme.successGreen, '/faculty/attendance'),
                _buildQuickAction(context, 'UPLOAD\nMARKS', Icons.cloud_upload_rounded, AppTheme.primaryColor, '/faculty/marks'),
              ],
            ),
            const SizedBox(height: 40),

            // ── Today's Schedule ─────────────────
            Text('📅 TODAY\'S LECTURES', style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 2)),
            const SizedBox(height: 20),
            ..._buildSchedule(context),
            const SizedBox(height: 40),

            // ── Faculty Badges ───────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('🏅 YOUR PRESTIGE', style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 2)),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/faculty/badges'), 
                  child: Text('VIEW ALL →', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 11))
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 140,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: badges.length,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.only(right: 16),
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

  List<Widget> _buildSchedule(BuildContext context) {
    final lectures = [
      {'time': '09:00 AM', 'subject': 'Data Structures', 'class': 'CS-A', 'room': 'Room 301'},
      {'time': '11:00 AM', 'subject': 'Algorithms', 'class': 'CS-B', 'room': 'Room 205'},
      {'time': '02:00 PM', 'subject': 'Data Structures Lab', 'class': 'CS-A', 'room': 'Lab 102'},
    ];

    return lectures.map((l) => Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.05)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(l['time']!, style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 11)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l['subject']!, style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold, fontSize: 15, letterSpacing: -0.2)),
                const SizedBox(height: 4),
                Text('${l['class']} · ${l['room']}', style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5), fontSize: 12, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.successGreen.withValues(alpha: 0.1),
              foregroundColor: AppTheme.successGreen,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('ATTENDANCE', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 1)),
          ),
        ],
      ),
    )).toList();
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        children: [
          DrawerHeader(
            margin: EdgeInsets.zero,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.primaryColor, AppTheme.successGreen],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white.withValues(alpha: 0.2),
                      child: const Icon(Icons.person_rounded, color: Colors.white, size: 30),
                    ),
                    const SizedBox(height: 12),
                    Text(AuthService.currentUser?.name ?? 'Faculty',
                        style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
                    Text('University Faculty Member',
                        style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 12, fontWeight: FontWeight.w500)),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                _buildDrawerItem(context, 'Academic Dashboard', Icons.dashboard_rounded, true, () => Navigator.pop(context)),
                _buildDrawerItem(context, 'Mark Attendance', Icons.fact_check_rounded, false, () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/faculty/attendance');
                }),
                _buildDrawerItem(context, 'Upload Marks', Icons.cloud_upload_rounded, false, () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/faculty/marks');
                }),
                _buildDrawerItem(context, 'Achievement Badges', Icons.military_tech_rounded, false, () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/faculty/badges');
                }),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Divider(height: 1, thickness: 1),
                ),
                _buildDrawerItem(context, 'Sign Out', Icons.logout_rounded, false, () {
                  AuthService.logout();
                  Navigator.pushReplacementNamed(context, '/login');
                }, isDestructive: true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(BuildContext context, String title, IconData icon, bool isSelected, VoidCallback onTap, {bool isDestructive = false}) {
    final color = isDestructive ? AppTheme.dangerRed : (isSelected ? AppTheme.primaryColor : Theme.of(context).colorScheme.onSurface);
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: ListTile(
        leading: Icon(icon, color: color, size: 22),
        title: Text(title, style: TextStyle(color: color, fontWeight: isSelected ? FontWeight.bold : FontWeight.w600, fontSize: 14)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        selected: isSelected,
        selectedTileColor: AppTheme.primaryColor.withValues(alpha: 0.08),
        onTap: onTap,
      ),
    );
  }
}
