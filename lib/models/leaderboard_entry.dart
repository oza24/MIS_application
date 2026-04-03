class LeaderboardEntry {
  final String id;
  final String name;
  final int rank;
  final int score;
  final String badgeLevel;
  final String className;
  final double attendancePercent;
  final double marksPercent;
  final double activitiesPercent;
  final String? avatarUrl;

  LeaderboardEntry({
    required this.id,
    required this.name,
    required this.rank,
    required this.score,
    required this.badgeLevel,
    this.className = '',
    this.attendancePercent = 0,
    this.marksPercent = 0,
    this.activitiesPercent = 0,
    this.avatarUrl,
  });
}

class ClassLeaderboardEntry {
  final String className;
  final int rank;
  final double avgPerformance;
  final int totalBadgePoints;
  final int studentCount;

  ClassLeaderboardEntry({
    required this.className,
    required this.rank,
    required this.avgPerformance,
    required this.totalBadgePoints,
    required this.studentCount,
  });
}
