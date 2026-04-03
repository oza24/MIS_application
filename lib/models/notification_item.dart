import 'package:flutter/material.dart';

enum NotificationType {
  badgeUnlocked,
  rankUpdate,
  attendanceAlert,
  eventReminder,
  streakMilestone,
}

class NotificationItem {
  final String id;
  final String title;
  final String message;
  final NotificationType type;
  final DateTime timestamp;
  final bool isRead;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.timestamp,
    this.isRead = false,
  });

  IconData get icon {
    switch (type) {
      case NotificationType.badgeUnlocked:
        return Icons.military_tech;
      case NotificationType.rankUpdate:
        return Icons.leaderboard;
      case NotificationType.attendanceAlert:
        return Icons.warning_amber_rounded;
      case NotificationType.eventReminder:
        return Icons.event;
      case NotificationType.streakMilestone:
        return Icons.local_fire_department;
    }
  }

  Color get color {
    switch (type) {
      case NotificationType.badgeUnlocked:
        return const Color(0xFFFFD700);
      case NotificationType.rankUpdate:
        return const Color(0xFF7C4DFF);
      case NotificationType.attendanceAlert:
        return const Color(0xFFFF5252);
      case NotificationType.eventReminder:
        return const Color(0xFF00E676);
      case NotificationType.streakMilestone:
        return const Color(0xFFFF6D00);
    }
  }
}
