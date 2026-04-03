class ScoreCalculator {
  static double calculateOverallScore({
    required double attendance,
    required double marks,
    required double activities,
  }) {
    return (attendance * 0.4) + (marks * 0.4) + (activities * 0.2);
  }

  static String getStreakLevel(int days) {
    if (days >= 90) return 'Platinum';
    if (days >= 60) return 'Diamond';
    if (days >= 30) return 'Gold';
    if (days >= 15) return 'Silver';
    if (days >= 7) return 'Bronze';
    if (days >= 3) return 'Bonus';
    return 'None';
  }

  static int classesNeededForThreshold(
      int attendedClasses, int totalClasses, double threshold) {
    if (totalClasses == 0) return 0;
    if ((attendedClasses / totalClasses) * 100 >= threshold) return 0;
    int needed = 0;
    int attended = attendedClasses;
    int total = totalClasses;
    while ((attended / total) * 100 < threshold) {
      attended++;
      total++;
      needed++;
      if (needed > 100) break;
    }
    return needed;
  }

  static String getImprovementSuggestion(double attendance, double marks, double activities) {
    double score = calculateOverallScore(
        attendance: attendance, marks: marks, activities: activities);

    if (score >= 90) return 'Outstanding! Keep maintaining this excellence!';
    if (attendance < marks && attendance < activities) {
      double needed = (80 - score) / 0.4;
      return 'Improve attendance by ${needed.toStringAsFixed(0)}% to boost your rank!';
    }
    if (marks < attendance && marks < activities) {
      double needed = (80 - score) / 0.4;
      return 'Focus on improving marks by ${needed.toStringAsFixed(0)}% to level up!';
    }
    return 'Participate in more activities to unlock new badges!';
  }
}
