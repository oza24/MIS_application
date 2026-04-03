import 'package:flutter/material.dart';
import '../constants/app_theme.dart';

class LeaderboardItemWidget extends StatelessWidget {
  final int rank;
  final String name;
  final int score;
  final String badgeLevel;
  final bool isCurrentUser;

  const LeaderboardItemWidget({
    super.key,
    required this.rank,
    required this.name,
    required this.score,
    required this.badgeLevel,
    this.isCurrentUser = false,
  });

  Color get _rankColor {
    switch (rank) {
      case 1:
        return AppTheme.goldColor;
      case 2:
        return AppTheme.silverColor;
      case 3:
        return AppTheme.bronzeColor;
      default:
        return Colors.white54;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isCurrentUser
            ? AppTheme.primaryColor.withValues(alpha: 0.2)
            : const Color(0xFF16213E),
        borderRadius: BorderRadius.circular(14),
        border: isCurrentUser
            ? Border.all(color: AppTheme.primaryColor.withValues(alpha: 0.5), width: 1.5)
            : null,
      ),
      child: Row(
        children: [
          // Rank
          SizedBox(
            width: 35,
            child: rank <= 3
                ? Icon(Icons.emoji_events, color: _rankColor, size: 26)
                : Text(
                    '#$rank',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
          const SizedBox(width: 12),
          // Avatar
          CircleAvatar(
            radius: 20,
            backgroundColor: _rankColor.withValues(alpha: 0.3),
            child: Text(
              name[0],
              style: TextStyle(
                color: _rankColor,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Name
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: isCurrentUser ? FontWeight.bold : FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                if (isCurrentUser)
                  const Text(
                    'You',
                    style: TextStyle(color: AppTheme.accentGold, fontSize: 11),
                  ),
              ],
            ),
          ),
          // Score
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                score.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: _getBadgeLevelColor().withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  badgeLevel,
                  style: TextStyle(
                    color: _getBadgeLevelColor(),
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getBadgeLevelColor() {
    switch (badgeLevel) {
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
        return Colors.grey;
    }
  }
}
