import 'package:flutter/material.dart';

class AppBadge {
  final String id;
  final String name;
  final String category;
  final String level;
  final String description;
  final String criteria;
  final bool isUnlocked;
  final IconData icon;
  final double progress;

  AppBadge({
    required this.id,
    required this.name,
    required this.category,
    required this.level,
    required this.description,
    required this.criteria,
    this.isUnlocked = false,
    this.icon = Icons.military_tech,
    this.progress = 0.0,
  });

  Color get levelColor {
    switch (level) {
      case 'Bronze':
        return const Color(0xFFCD7F32);
      case 'Silver':
        return const Color(0xFFC0C0C0);
      case 'Gold':
        return const Color(0xFFFFD700);
      case 'Diamond':
        return const Color(0xFFB9F2FF);
      case 'Platinum':
        return const Color(0xFFE5E4E2);
      default:
        return Colors.grey;
    }
  }
}
