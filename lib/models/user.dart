import '../constants/app_constants.dart';

class AppUser {
  final String id;
  final String name;
  final String email;
  final UserRole role;
  final String? avatarUrl;
  final int totalScore;
  final int rank;
  final double attendancePercent;
  final double marksPercent;
  final double activitiesPercent;
  final int currentStreak;
  final String department;
  final String className;

  AppUser({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.avatarUrl,
    this.totalScore = 0,
    this.rank = 0,
    this.attendancePercent = 0,
    this.marksPercent = 0,
    this.activitiesPercent = 0,
    this.currentStreak = 0,
    this.department = '',
    this.className = '',
  });

  double get overallScore =>
      (attendancePercent * 0.4) + (marksPercent * 0.4) + (activitiesPercent * 0.2);

  String get streakLevel {
    if (currentStreak >= 90) return 'Platinum';
    if (currentStreak >= 60) return 'Diamond';
    if (currentStreak >= 30) return 'Gold';
    if (currentStreak >= 15) return 'Silver';
    if (currentStreak >= 7) return 'Bronze';
    if (currentStreak >= 3) return 'Bonus';
    return 'None';
  }
}
