import 'package:flutter/material.dart';
import '../../constants/app_theme.dart';
import '../../constants/app_constants.dart';
import '../../services/mock_data_service.dart';
import '../../widgets/podium_widget.dart';
import '../../widgets/leaderboard_item.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedFilter = 'Overall';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final leaderboard = MockDataService.getMockLeaderboard();
    final classLeaderboard = MockDataService.getMockClassLeaderboard();

    // Sort based on filter
    final sorted = List.of(leaderboard);
    switch (_selectedFilter) {
      case 'Attendance':
        sorted.sort((a, b) => b.attendancePercent.compareTo(a.attendancePercent));
        break;
      case 'Marks':
        sorted.sort((a, b) => b.marksPercent.compareTo(a.marksPercent));
        break;
      case 'Activities':
        sorted.sort((a, b) => b.activitiesPercent.compareTo(a.activitiesPercent));
        break;
      default:
        sorted.sort((a, b) => b.score.compareTo(a.score));
    }

    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(
        title: const Text('Leaderboard'),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppTheme.accentGold,
          labelColor: AppTheme.accentGold,
          unselectedLabelColor: Colors.white54,
          tabs: const [
            Tab(text: 'Students'),
            Tab(text: 'Classes'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // ── Student Leaderboard ────────────────
          Column(
            children: [
              // Filters
              SizedBox(
                height: 50,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  children: AppConstants.leaderboardFilters.map((filter) {
                    final isSelected = _selectedFilter == filter;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(filter),
                        selected: isSelected,
                        onSelected: (_) => setState(() => _selectedFilter = filter),
                        selectedColor: AppTheme.primaryColor,
                        backgroundColor: AppTheme.surfaceCard,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : Colors.white54,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                        side: BorderSide.none,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      ),
                    );
                  }).toList(),
                ),
              ),
              // Podium
              if (sorted.length >= 3)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: PodiumWidget(
                    firstName: sorted[0].name,
                    firstScore: sorted[0].score,
                    secondName: sorted[1].name,
                    secondScore: sorted[1].score,
                    thirdName: sorted[2].name,
                    thirdScore: sorted[2].score,
                  ),
                ),
              const SizedBox(height: 12),
              // Rest of list
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: sorted.length,
                  itemBuilder: (context, index) {
                    final entry = sorted[index];
                    return LeaderboardItemWidget(
                      rank: index + 1,
                      name: entry.name,
                      score: entry.score,
                      badgeLevel: entry.badgeLevel,
                      isCurrentUser: entry.id == 's1',
                    );
                  },
                ),
              ),
            ],
          ),

          // ── Class Leaderboard ──────────────────
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: classLeaderboard.length,
            itemBuilder: (context, index) {
              final cls = classLeaderboard[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceCard,
                  borderRadius: BorderRadius.circular(16),
                  border: index == 0
                      ? Border.all(color: AppTheme.accentGold.withValues(alpha: 0.5), width: 1.5)
                      : null,
                ),
                child: Row(
                  children: [
                    // Rank
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: index < 3
                            ? [AppTheme.goldColor, AppTheme.silverColor, AppTheme.bronzeColor][index].withValues(alpha: 0.2)
                            : Colors.white10,
                      ),
                      child: Center(
                        child: Text(
                          '#${cls.rank}',
                          style: TextStyle(
                            color: index < 3
                                ? [AppTheme.goldColor, AppTheme.silverColor, AppTheme.bronzeColor][index]
                                : Colors.white54,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(cls.className,
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                          Text('${cls.studentCount} students · Avg: ${cls.avgPerformance.toStringAsFixed(1)}%',
                              style: const TextStyle(color: Colors.white54, fontSize: 12)),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('${cls.totalBadgePoints}',
                            style: const TextStyle(color: AppTheme.accentGold, fontWeight: FontWeight.bold, fontSize: 18)),
                        const Text('badge pts', style: TextStyle(color: Colors.white38, fontSize: 10)),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
