class AppConstants {
  static const double attendanceThreshold = 75.0;
  static const double attendanceWeight = 0.4;
  static const double marksWeight = 0.4;
  static const double activitiesWeight = 0.2;

  static const Map<String, int> streakRewards = {
    'Bonus': 3,
    'Bronze': 7,
    'Silver': 15,
    'Gold': 30,
    'Diamond': 60,
    'Platinum': 90,
  };

  static const List<String> badgeLevels = [
    'Bronze',
    'Silver',
    'Gold',
    'Diamond',
    'Platinum',
  ];

  static const List<String> badgeCategories = [
    'Attendance',
    'Marks',
    'Activities',
    'Consistency',
  ];

  static const List<String> leaderboardFilters = [
    'Overall',
    'Attendance',
    'Marks',
    'Activities',
  ];

  static const List<String> eventLevels = [
    'Participation',
    'Active',
    'Finalist',
    'Winner',
    'Multi-winner',
  ];
}

enum UserRole {
  student,
  faculty,
  admin,
  staff,
}

extension UserRoleExtension on UserRole {
  String get label {
    switch (this) {
      case UserRole.student:
        return 'Student';
      case UserRole.faculty:
        return 'Faculty';
      case UserRole.admin:
        return 'Admin';
      case UserRole.staff:
        return 'Staff';
    }
  }
}
