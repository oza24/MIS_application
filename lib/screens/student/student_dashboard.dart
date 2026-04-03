import 'package:flutter/material.dart';
import '../../constants/app_theme.dart';
import '../../services/mock_data_service.dart';
import '../../widgets/score_card.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/streak_widget.dart';
import '../../widgets/attendance_alert_card.dart';
import '../../widgets/badge_widget.dart';
import '../../widgets/event_card.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockDataService.currentUser;
    final lowAttendance = MockDataService.getLowAttendanceSubjects();
    final badges = MockDataService.getUnlockedBadges();
    final events = MockDataService.getMockEvents();
    final notifications = MockDataService.getMockNotifications();

    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hi, ${user.name.split(' ').first} 👋',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text(user.department,
                style: TextStyle(fontSize: 12, color: Colors.white54)),
          ],
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined, color: Colors.white),
                onPressed: () {
                  Navigator.pushNamed(context, '/student/notifications');
                },
              ),
              if (notifications.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      color: AppTheme.dangerRed,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text('${notifications.length}',
                          style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: AppTheme.primaryColor,
              child: Text(user.name[0],
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Score Card ────────────────────────
            ScoreCard(
              totalScore: user.totalScore,
              rank: user.rank,
              progress: user.overallScore / 100,
            ),
            const SizedBox(height: 20),

            // ── Stats Row ─────────────────────────
            Row(
              children: [
                Expanded(
                  child: StatCard(
                    label: 'Attendance',
                    value: '${user.attendancePercent.toInt()}%',
                    icon: Icons.calendar_today,
                    color: AppTheme.successGreen,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatCard(
                    label: 'Marks',
                    value: '${user.marksPercent.toInt()}%',
                    icon: Icons.assessment,
                    color: AppTheme.primaryColor,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatCard(
                    label: 'Activities',
                    value: '${user.activitiesPercent.toInt()}%',
                    icon: Icons.emoji_events,
                    color: AppTheme.accentGold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // ── Streak Card ──────────────────────
            StreakWidget(
              currentStreak: user.currentStreak,
              rewardLevel: user.streakLevel,
            ),
            const SizedBox(height: 20),

            // ── Low Attendance Alerts ─────────────
            if (lowAttendance.isNotEmpty) ...[
              Row(
                children: [
                  const Icon(Icons.warning_amber_rounded, color: AppTheme.dangerRed, size: 20),
                  const SizedBox(width: 8),
                  const Text(
                    '🚨 Attendance Alerts',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ...lowAttendance.map((subject) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: AttendanceAlertCard(subject: subject),
              )),
              const SizedBox(height: 12),
            ],

            // ── Badge Preview ─────────────────────
            _sectionHeader('🏅 Your Badges', onSeeAll: () {
              // Handled by bottom nav
            }),
            const SizedBox(height: 10),
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: badges.length,
                itemBuilder: (context, index) {
                  return BadgeWidget(badge: badges[index]);
                },
              ),
            ),
            const SizedBox(height: 20),

            // ── Events / Hackathons ───────────────
            _sectionHeader('🎯 Upcoming Events', onSeeAll: () {
              Navigator.pushNamed(context, '/student/activities');
            }),
            const SizedBox(height: 10),
            SizedBox(
              height: 230,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: events.length,
                itemBuilder: (context, index) {
                  return EventCard(event: events[index]);
                },
              ),
            ),
            const SizedBox(height: 20),

            // ── Quick Actions ─────────────────────
            _sectionHeader('⚡ Quick Actions'),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _quickActionCard(
                    context,
                    icon: Icons.leaderboard,
                    label: 'Leaderboard',
                    colors: AppTheme.goldGradient,
                    onTap: () {},
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _quickActionCard(
                    context,
                    icon: Icons.analytics,
                    label: 'Performance',
                    colors: AppTheme.purpleGradient,
                    onTap: () {},
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title, {VoidCallback? onSeeAll}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (onSeeAll != null)
          GestureDetector(
            onTap: onSeeAll,
            child: Text(
              'See All →',
              style: TextStyle(color: AppTheme.accentGold, fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
      ],
    );
  }

  Widget _quickActionCard(BuildContext context,
      {required IconData icon,
      required String label,
      required List<Color> colors,
      VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: colors),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: colors[0].withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 24),
            const SizedBox(width: 10),
            Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
