import 'package:flutter/material.dart';

class Event {
  final String id;
  final String title;
  final String description;
  final String date;
  final String level;
  final bool isJoined;
  final bool isFeatured;
  final String category;
  final int participants;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.level,
    this.isJoined = false,
    this.isFeatured = false,
    this.category = 'Hackathon',
    this.participants = 0,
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
