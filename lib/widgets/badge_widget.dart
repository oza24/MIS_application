import 'package:flutter/material.dart';
import '../models/badge.dart';

class BadgeWidget extends StatelessWidget {
  final AppBadge badge;
  final VoidCallback? onTap;
  final bool showProgress;
  final double size;

  const BadgeWidget({
    super.key,
    required this.badge,
    this.onTap,
    this.showProgress = true,
    this.size = 80,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                // Glow effect for unlocked badges
                if (badge.isUnlocked)
                  Container(
                    width: size * 0.85,
                    height: size * 0.85,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: badge.levelColor.withValues(alpha: 0.5),
                          blurRadius: 12,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                  ),
                Container(
                  width: size * 0.85,
                  height: size * 0.85,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: badge.isUnlocked
                        ? LinearGradient(
                            colors: [
                              badge.levelColor,
                              badge.levelColor.withValues(alpha: 0.6),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                    color: badge.isUnlocked ? null : Colors.grey[200],
                    border: Border.all(
                      color: badge.isUnlocked ? badge.levelColor : Colors.white,
                      width: 3,
                    ),
                  ),
                  child: Icon(
                    badge.icon,
                    color: badge.isUnlocked ? Colors.white : Colors.grey[400],
                    size: size * 0.35,
                  ),
                ),
                if (!badge.isUnlocked)
                  Container(
                    width: size * 0.85,
                    height: size * 0.85,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                    child: Icon(
                      Icons.lock,
                      color: Colors.grey[400],
                      size: size * 0.25,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              badge.name,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface.withValues(alpha: badge.isUnlocked ? 1.0 : 0.5),
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (showProgress && !badge.isUnlocked) ...[
              const SizedBox(height: 4),
              SizedBox(
                width: size * 0.7,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: badge.progress,
                    backgroundColor: Colors.grey[300],
                    valueColor: AlwaysStoppedAnimation<Color>(badge.levelColor.withValues(alpha: 0.7)),
                    minHeight: 3,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
