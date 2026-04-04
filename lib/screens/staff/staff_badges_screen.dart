import 'package:flutter/material.dart';
import '../../services/mock_data_service.dart';
import '../../constants/app_theme.dart';
import '../../widgets/section_banner.dart';

class StaffBadgesScreen extends StatelessWidget {
  const StaffBadgesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final badges = MockDataService.getStaffBadges();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('Operational Milestones', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface, fontSize: 22, letterSpacing: -0.5)),
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: Theme.of(context).colorScheme.onSurface),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
              child: SectionBanner(
                title: "Achievement Hub",
                subtitle: "Unlock prestigious badges by demonstrating excellence in task completion, punctuality, and operational efficiency within the campus ecosystem.",
                icon: Icons.military_tech_rounded,
                color: AppTheme.accentGold,
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.72,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final badge = badges[index];
                  return Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 15, offset: const Offset(0, 5))],
                      border: badge.isUnlocked
                          ? Border.all(color: badge.levelColor.withValues(alpha: 0.1), width: 1.5)
                          : Border.all(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.03)),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            if (badge.isUnlocked)
                              Container(
                                width: 70, height: 70,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: RadialGradient(
                                    colors: [badge.levelColor.withValues(alpha: 0.2), badge.levelColor.withValues(alpha: 0.0)],
                                  ),
                                ),
                              ),
                            Opacity(
                              opacity: badge.isUnlocked ? 1.0 : 0.3,
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: badge.isUnlocked ? badge.levelColor.withValues(alpha: 0.1) : Colors.grey.withValues(alpha: 0.1),
                                  shape: BoxShape.circle,
                                  border: Border.all(color: badge.isUnlocked ? badge.levelColor.withValues(alpha: 0.2) : Colors.transparent, width: 2),
                                ),
                                child: Icon(badge.icon, color: badge.isUnlocked ? badge.levelColor : Colors.grey, size: 36),
                              ),
                            ),
                            if (!badge.isUnlocked)
                              Positioned(
                                bottom: -2, right: -2,
                                child: Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(color: Theme.of(context).cardColor, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)]),
                                  child: Icon(Icons.lock_rounded, color: Colors.grey.shade400, size: 14),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Text(badge.name, textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.w900, fontSize: 16)),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: (badge.isUnlocked ? badge.levelColor : Colors.grey).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(badge.level.toUpperCase(), style: TextStyle(color: badge.isUnlocked ? badge.levelColor : Colors.grey, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 1)),
                        ),
                        const SizedBox(height: 16),
                        if (!badge.isUnlocked)
                          Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: LinearProgressIndicator(
                                  value: badge.progress,
                                  backgroundColor: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.05),
                                  valueColor: AlwaysStoppedAnimation<Color>(badge.levelColor),
                                  minHeight: 6,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text('${(badge.progress * 100).toInt()}% towards unlock', style: TextStyle(color: Colors.grey.shade400, fontSize: 9, fontWeight: FontWeight.bold)),
                            ],
                          )
                        else
                          Text(badge.description, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis,
                              style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4), fontSize: 11, height: 1.4, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  );
                },
                childCount: badges.length,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 48)),
        ],
      ),
    );
  }
}

