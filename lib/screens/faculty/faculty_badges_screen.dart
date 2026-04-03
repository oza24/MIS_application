import 'package:flutter/material.dart';
import '../../constants/app_theme.dart';
import '../../services/mock_data_service.dart';
import '../../widgets/badge_widget.dart';

class FacultyBadgesScreen extends StatelessWidget {
  const FacultyBadgesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final badges = MockDataService.getFacultyBadges();

    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(title: const Text('Faculty Badges')),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.85,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: badges.length,
        itemBuilder: (context, index) {
          final badge = badges[index];
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.surfaceCard,
              borderRadius: BorderRadius.circular(16),
              border: badge.isUnlocked
                  ? Border.all(color: badge.levelColor.withValues(alpha: 0.4), width: 1.5)
                  : Border.all(color: Colors.white10),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: badge.isUnlocked ? badge.levelColor.withValues(alpha: 0.3) : Colors.grey[800],
                  child: Icon(badge.icon, color: badge.isUnlocked ? badge.levelColor : Colors.grey[600], size: 28),
                ),
                const SizedBox(height: 10),
                Text(badge.name, textAlign: TextAlign.center,
                    style: TextStyle(color: badge.isUnlocked ? Colors.white : Colors.white54, fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: badge.levelColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(badge.level, style: TextStyle(color: badge.levelColor, fontSize: 11, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 6),
                Text(badge.description, textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white38, fontSize: 10)),
                if (!badge.isUnlocked) ...[
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: badge.progress,
                      backgroundColor: Colors.grey[700],
                      valueColor: AlwaysStoppedAnimation<Color>(badge.levelColor),
                      minHeight: 4,
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
