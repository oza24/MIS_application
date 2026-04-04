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
    final Color rankColor = _rankColor;
    final bool isTop3 = rank <= 3;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isCurrentUser ? AppTheme.primaryColor.withValues(alpha: 0.05) : Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10, offset: const Offset(0, 4)),
          if (isCurrentUser) BoxShadow(color: AppTheme.primaryColor.withValues(alpha: 0.1), blurRadius: 15, spreadRadius: -2),
        ],
        border: Border.all(
          color: isCurrentUser 
            ? AppTheme.primaryColor.withValues(alpha: 0.2) 
            : isTop3 ? rankColor.withValues(alpha: 0.1) : Colors.black.withValues(alpha: 0.01), 
          width: 1.5
        ),
      ),
      child: Row(
        children: [
          // Rank Indicator
          SizedBox(
            width: 36,
            child: isTop3
                ? Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: rankColor.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.military_tech_rounded, color: rankColor, size: 20),
                  )
                : Center(
                    child: Text(
                      '#$rank',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.3),
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
          ),
          const SizedBox(width: 16),
          // Avatar
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: rankColor.withValues(alpha: 0.2), width: 1.5),
            ),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: isTop3 ? rankColor.withValues(alpha: 0.1) : Colors.grey.withValues(alpha: 0.05),
              child: Text(
                name[0],
                style: TextStyle(
                  color: isTop3 ? rankColor : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Identity
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        letterSpacing: -0.2,
                      ),
                    ),
                    if (isCurrentUser) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text('YOU', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                _buildModernBadge(badgeLevel, _getBadgeLevelColor()),
              ],
            ),
          ),
          // Performance Metrics
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                score.toString(),
                style: TextStyle(
                  color: isTop3 ? rankColor : Theme.of(context).colorScheme.onSurface,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  letterSpacing: -0.5,
                ),
              ),
              Text(
                'EXPERIENCE',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.2),
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildModernBadge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          color: color,
          fontSize: 8,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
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
