import 'package:flutter/material.dart';
import '../../constants/app_theme.dart';
import '../../services/mock_data_service.dart';
import '../../widgets/score_card.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/streak_widget.dart';
import '../../widgets/attendance_alert_card.dart';
import '../../widgets/section_banner.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockDataService.currentUser;
    final lowAttendance = MockDataService.getLowAttendanceSubjects();
    final notifications = MockDataService.getMockNotifications();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          // ── Premium Hero Header ──
          SliverAppBar(
            expandedHeight: 170,
            floating: false,
            pinned: true,
            elevation: 0,
            stretch: true,
            backgroundColor: AppTheme.primaryColor,
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [
                StretchMode.zoomBackground,
                StretchMode.blurBackground
              ],
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Stack(
                  children: [
                    // Decorative Abstract Shapes
                    Positioned(
                      top: -50,
                      right: -50,
                      child: Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 100, 24, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color:
                                          Colors.white.withValues(alpha: 0.3),
                                      width: 2),
                                ),
                                child: CircleAvatar(
                                  radius: 28,
                                  backgroundColor: Colors.white24,
                                  child: Text(user.name[0],
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold)),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('WELCOME BACK,',
                                        style: TextStyle(
                                            color: Colors.white
                                                .withValues(alpha: 0.6),
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                            letterSpacing: 2)),
                                    Text(user.name.split(' ').first,
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 32,
                                            fontWeight: FontWeight.bold,
                                            height: 1.1)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          Text(user.department,
                              style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.8),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              Stack(
                alignment: Alignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.notifications_none_rounded,
                        color: Colors.white),
                    onPressed: () =>
                        Navigator.pushNamed(context, '/student/notifications'),
                  ),
                  if (notifications.isNotEmpty)
                    Positioned(
                      right: 12,
                      top: 12,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                            color: Colors.redAccent, shape: BoxShape.circle),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 8),
            ],
          ),

          SliverToBoxAdapter(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── OVERVIEW BANNER (The "What is this for" piece) ──
                  SectionBanner(
                    title: 'Your Academic Mastery Hub',
                    subtitle:
                        'Master your university journey. This is your mission control for synchronized records, real-time performance tracking, and prestigious achievement collection.',
                    icon: Icons.hub_rounded,
                    color: AppTheme.primaryColor,
                  ),

                  // ── Score Card ────────────────────────
                  ScoreCard(
                    totalScore: user.totalScore,
                    rank: user.rank,
                    progress: user.overallScore / 100,
                  ),
                  const SizedBox(height: 32),

                  // ── Stats Grid ────────────────────────
                  _sectionHeader(context, '📈 Performance Metrics'),
                  const SizedBox(height: 16),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 3,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.70,
                    children: [
                      StatCard(
                          label: 'ATTENDANCE',
                          value: '${user.attendancePercent.toInt()}%',
                          icon: Icons.calendar_today_rounded,
                          color: AppTheme.successGreen),
                      StatCard(
                          label: 'GRADES',
                          value: '${user.marksPercent.toInt()}%',
                          icon: Icons.auto_graph_rounded,
                          color: AppTheme.primaryColor),
                      StatCard(
                          label: 'PRESTIGE',
                          value: '${user.activitiesPercent.toInt()}%',
                          icon: Icons.local_fire_department_rounded,
                          color: AppTheme.accentGold),
                    ],
                  ),
                  const SizedBox(height: 40),

                  // ── Streak Widget ──────────────────────
                  _sectionHeader(context, '🔥 Daily Commitment'),
                  const SizedBox(height: 16),
                  StreakWidget(
                      currentStreak: user.currentStreak,
                      rewardLevel: user.streakLevel),
                  const SizedBox(height: 40),

                  // ── Low Attendance Alerts ─────────────
                  if (lowAttendance.isNotEmpty) ...[
                    _sectionHeader(context, '🚨 Active Alerts'),
                    const SizedBox(height: 16),
                    ...lowAttendance.map(
                        (subject) => AttendanceAlertCard(subject: subject)),
                    const SizedBox(height: 40),
                  ],

                  // ── Quick Actions ─────────────────────
                  _sectionHeader(context, '⚡ Mission Control'),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                          child: _quickActionCard(context,
                              icon: Icons.emoji_events_rounded,
                              label: 'Leaderboard',
                              colors: AppTheme.goldGradient,
                              onTap: () => Navigator.pushNamed(
                                  context, '/student/leaderboard'))),
                      const SizedBox(width: 16),
                      Expanded(
                          child: _quickActionCard(context,
                              icon: Icons.data_usage_rounded,
                              label: 'Deep Insights',
                              colors: AppTheme.purpleGradient,
                              onTap: () => Navigator.pushNamed(
                                  context, '/student/performance'))),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(BuildContext context, String title,
      {VoidCallback? onSeeAll}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
        if (onSeeAll != null)
          TextButton(
              onPressed: onSeeAll,
              child: Text('View Details →',
                  style: TextStyle(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 13))),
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
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
              colors: colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
                color: colors[0].withValues(alpha: 0.3),
                blurRadius: 15,
                offset: const Offset(0, 8))
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 24),
            const SizedBox(width: 10),
            Text(label,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15)),
          ],
        ),
      ),
    );
  }
}
