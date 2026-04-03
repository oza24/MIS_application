import 'package:flutter/material.dart';

class Subject {
  final String name;
  final double attendance;
  final double marks;
  final int totalClasses;
  final int attendedClasses;

  Subject({
    required this.name,
    required this.attendance,
    this.marks = 0,
    this.totalClasses = 50,
    this.attendedClasses = 0,
  });

  bool get isLowAttendance => attendance < 75.0;
  bool get isCriticalAttendance => attendance < 60.0;

  Color get attendanceColor {
    if (attendance >= 75) return const Color(0xFF00E676);
    if (attendance >= 60) return const Color(0xFFFFD600);
    return const Color(0xFFFF5252);
  }

  String get attendanceStatus {
    if (attendance >= 75) return 'Safe';
    if (attendance >= 60) return 'Warning';
    return 'Critical';
  }

  int get classesNeededFor75 {
    if (attendance >= 75) return 0;
    int needed = 0;
    int attended = attendedClasses;
    int total = totalClasses;
    while ((attended / total) * 100 < 75) {
      attended++;
      total++;
      needed++;
    }
    return needed;
  }
}
