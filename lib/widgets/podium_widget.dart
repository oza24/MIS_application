import 'package:flutter/material.dart';
import '../constants/app_theme.dart';

class PodiumWidget extends StatelessWidget {
  final String firstName;
  final int firstScore;
  final String secondName;
  final int secondScore;
  final String thirdName;
  final int thirdScore;

  const PodiumWidget({
    super.key,
    required this.firstName,
    required this.firstScore,
    required this.secondName,
    required this.secondScore,
    required this.thirdName,
    required this.thirdScore,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF16213E),
            const Color(0xFF1A1A2E),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Text(
            '🏆 Top 3',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // 2nd place
              _buildPodiumItem(
                name: secondName,
                score: secondScore,
                rank: 2,
                height: 90,
                color: AppTheme.silverColor,
              ),
              const SizedBox(width: 8),
              // 1st place
              _buildPodiumItem(
                name: firstName,
                score: firstScore,
                rank: 1,
                height: 120,
                color: AppTheme.goldColor,
              ),
              const SizedBox(width: 8),
              // 3rd place
              _buildPodiumItem(
                name: thirdName,
                score: thirdScore,
                rank: 3,
                height: 70,
                color: AppTheme.bronzeColor,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPodiumItem({
    required String name,
    required int score,
    required int rank,
    required double height,
    required Color color,
  }) {
    return Column(
      children: [
        // Avatar with glow for 1st
        Stack(
          alignment: Alignment.center,
          children: [
            if (rank == 1)
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: color.withValues(alpha: 0.6),
                      blurRadius: 16,
                      spreadRadius: 4,
                    ),
                  ],
                ),
              ),
            CircleAvatar(
              radius: rank == 1 ? 28 : 22,
              backgroundColor: color.withValues(alpha: 0.3),
              child: Text(
                name.isNotEmpty ? name[0] : '?',
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                  fontSize: rank == 1 ? 22 : 18,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          name.split(' ').first,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          '$score pts',
          style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        // Podium bar
        Container(
          width: 85,
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                color.withValues(alpha: 0.6),
                color.withValues(alpha: 0.2),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          child: Center(
            child: Text(
              '#$rank',
              style: TextStyle(
                color: color,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
