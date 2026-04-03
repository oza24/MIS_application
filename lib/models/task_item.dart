import 'package:flutter/material.dart';

enum TaskStatus {
  pending,
  inProgress,
  completed,
  overdue,
}

class TaskItem {
  final String id;
  final String title;
  final String description;
  final TaskStatus status;
  final DateTime dueDate;
  final String priority;
  final String assignedTo;

  TaskItem({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.dueDate,
    this.priority = 'Medium',
    this.assignedTo = '',
  });

  Color get statusColor {
    switch (status) {
      case TaskStatus.pending:
        return Colors.orange;
      case TaskStatus.inProgress:
        return Colors.blue;
      case TaskStatus.completed:
        return const Color(0xFF00E676);
      case TaskStatus.overdue:
        return Colors.red;
    }
  }

  String get statusLabel {
    switch (status) {
      case TaskStatus.pending:
        return 'Pending';
      case TaskStatus.inProgress:
        return 'In Progress';
      case TaskStatus.completed:
        return 'Completed';
      case TaskStatus.overdue:
        return 'Overdue';
    }
  }

  IconData get statusIcon {
    switch (status) {
      case TaskStatus.pending:
        return Icons.hourglass_empty;
      case TaskStatus.inProgress:
        return Icons.play_circle_outline;
      case TaskStatus.completed:
        return Icons.check_circle;
      case TaskStatus.overdue:
        return Icons.error_outline;
    }
  }
}
