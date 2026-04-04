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
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(36),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 30, offset: const Offset(0, 15)),
        ],
      ),
      child: Column(
        children: [
          Text(
            'GLORY PODIUM',
            style: TextStyle(
              color: AppTheme.primaryColor,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 3,
            ),
          ),
          const SizedBox(height: 48),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // 2nd place
                _buildModernPodium(
                  context,
                  name: secondName,
                  score: secondScore,
                  rank: 2,
                  height: 110,
                  baseColor: AppTheme.silverColor,
                  gradient: [const Color(0xFFBDC3C7), const Color(0xFF2C3E50)],
                ),
                const SizedBox(width: 12),
                // 1st place
                _buildModernPodium(
                  context,
                  name: firstName,
                  score: firstScore,
                  rank: 1,
                  height: 160,
                  baseColor: AppTheme.goldColor,
                  gradient: AppTheme.goldGradient,
                  isMajor: true,
                ),
                const SizedBox(width: 12),
                // 3rd place
                _buildModernPodium(
                  context,
                  name: thirdName,
                  score: thirdScore,
                  rank: 3,
                  height: 90,
                  baseColor: AppTheme.bronzeColor,
                  gradient: [const Color(0xFFD38312), const Color(0xFFA83279)],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernPodium(
    BuildContext context, {
    required String name,
    required int score,
    required int rank,
    required double height,
    required Color baseColor,
    required List<Color> gradient,
    bool isMajor = false,
  }) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.topCenter,
          clipBehavior: Clip.none,
          children: [
            if (isMajor)
              const Positioned(
                top: -30,
                child: Icon(Icons.auto_awesome_rounded, color: AppTheme.goldColor, size: 32),
              ),
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: gradient),
                boxShadow: [
                  BoxShadow(color: baseColor.withValues(alpha: 0.3), blurRadius: 15, offset: const Offset(0, 8)),
                ],
              ),
              child: CircleAvatar(
                radius: isMajor ? 36 : 28,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: isMajor ? 33 : 25,
                  backgroundColor: baseColor.withValues(alpha: 0.1),
                  child: Text(
                    name.isNotEmpty ? name[0] : '?',
                    style: TextStyle(color: baseColor, fontWeight: FontWeight.bold, fontSize: isMajor ? 28 : 20),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: -10,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(color: baseColor, shape: BoxShape.circle),
                  child: Text('#$rank', style: const TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          name.split(' ').first,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurface,
            fontWeight: FontWeight.bold,
            fontSize: isMajor ? 15 : 13,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          '$score',
          style: TextStyle(color: baseColor, fontSize: isMajor ? 18 : 14, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Container(
          width: 76,
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [gradient[0].withValues(alpha: 0.8), gradient[1].withValues(alpha: 0.9)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            boxShadow: [
              BoxShadow(color: gradient[0].withValues(alpha: 0.2), blurRadius: 10, offset: const Offset(0, 5)),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'PTS',
                style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1),
              ),
              const Icon(Icons.keyboard_arrow_up_rounded, color: Colors.white, size: 16),
            ],
          ),
        ),
      ],
    );
  }
}
