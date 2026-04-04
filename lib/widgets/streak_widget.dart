import 'package:flutter/material.dart';
import '../constants/app_theme.dart';

class StreakWidget extends StatelessWidget {
  final int currentStreak;
  final String rewardLevel;

  const StreakWidget({
    super.key,
    required this.currentStreak,
    required this.rewardLevel,
  });

  Color get _levelColor {
    switch (rewardLevel) {
      case 'Platinum':
        return AppTheme.platinumColor;
      case 'Diamond':
        return AppTheme.diamondColor;
      case 'Gold':
        return AppTheme.goldColor;
      case 'Silver':
        return AppTheme.silverColor;
      case 'Bronze':
        return AppTheme.bronzeColor;
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFFFF6D00).withValues(alpha: 0.2),
            const Color(0xFFFF9100).withValues(alpha: 0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFFF6D00).withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Fire icon with glow
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFF6D00).withValues(alpha: 0.2),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFF6D00).withValues(alpha: 0.3),
                  blurRadius: 12,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Icon(
              Icons.local_fire_department,
              color: Color(0xFFFF6D00),
              size: 28,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '🔥 $currentStreak Day Streak!',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: _levelColor.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: _levelColor.withValues(alpha: 0.5)),
                      ),
                      child: Text(
                        rewardLevel,
                        style: TextStyle(
                          color: _levelColor,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      _getNextMilestone(),
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getNextMilestone() {
    if (currentStreak < 7) return '${7 - currentStreak} days to Bronze';
    if (currentStreak < 15) return '${15 - currentStreak} days to Silver';
    if (currentStreak < 30) return '${30 - currentStreak} days to Gold';
    if (currentStreak < 60) return '${60 - currentStreak} days to Diamond';
    if (currentStreak < 90) return '${90 - currentStreak} days to Platinum';
    return 'Max level reached! 🎉';
  }
}
