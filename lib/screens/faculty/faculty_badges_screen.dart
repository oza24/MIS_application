import 'package:flutter/material.dart';
import '../../services/mock_data_service.dart';

class FacultyBadgesScreen extends StatelessWidget {
  const FacultyBadgesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final badges = MockDataService.getFacultyBadges();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('Faculty Badges', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface)),
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: Theme.of(context).colorScheme.onSurface),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.75,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: badges.length,
        itemBuilder: (context, index) {
                final badge = badges[index];
                return Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10)],
                    border: badge.isUnlocked
                        ? Border.all(color: badge.levelColor.withValues(alpha: 0.15), width: 1.5)
                        : Border.all(color: Colors.black.withValues(alpha: 0.01)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          if (badge.isUnlocked)
                            Container(
                              width: 60, height: 60,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: [BoxShadow(color: badge.levelColor.withValues(alpha: 0.2), blurRadius: 12, spreadRadius: 2)],
                              ),
                            ),
                          Opacity(
                            opacity: badge.isUnlocked ? 1.0 : 0.4,
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: badge.isUnlocked ? badge.levelColor.withValues(alpha: 0.1) : Colors.grey.withValues(alpha: 0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(badge.icon, color: badge.isUnlocked ? badge.levelColor : Colors.grey, size: 32),
                            ),
                          ),
                          if (!badge.isUnlocked)
                            Positioned(
                              bottom: 0, right: 0,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)]),
                                child: Icon(Icons.lock, color: Colors.grey, size: 12),
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: 16),
                      Text(badge.name, textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: badge.isUnlocked ? 1.0 : 0.5), fontWeight: FontWeight.bold, fontSize: 15)),
                      SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: badge.levelColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(badge.level, style: TextStyle(color: badge.levelColor, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                      SizedBox(height: 12),
                      Text(badge.description, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: Colors.grey.shade500, fontSize: 11, height: 1.3)),
                      if (!badge.isUnlocked) ...[
                        SizedBox(height: 14),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: badge.progress,
                            backgroundColor: Colors.black.withValues(alpha: 0.05),
                            valueColor: AlwaysStoppedAnimation<Color>(badge.levelColor),
                            minHeight: 5,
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

