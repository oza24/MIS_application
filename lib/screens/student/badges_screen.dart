import 'package:flutter/material.dart';
import '../../constants/app_theme.dart';
import '../../services/mock_data_service.dart';
import '../../models/badge.dart';
import '../../constants/app_constants.dart';

class BadgesScreen extends StatefulWidget {
  const BadgesScreen({super.key});

  @override
  State<BadgesScreen> createState() => _BadgesScreenState();
}

class _BadgesScreenState extends State<BadgesScreen> {
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final allBadges = MockDataService.getMockBadges();
    final categories = ['All', ...AppConstants.badgeCategories];
    final filteredBadges = _selectedCategory == 'All'
        ? allBadges
        : allBadges.where((b) => b.category == _selectedCategory).toList();

    final unlocked = allBadges.where((b) => b.isUnlocked).length;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('PRESTIGE COLLECTION', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface, fontSize: 18, letterSpacing: 1.5)),
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: Theme.of(context).colorScheme.onSurface),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 24, top: 8, bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              gradient: AppTheme.goldGradient.map((c) => c.withValues(alpha: 0.1)).toList().isNotEmpty 
                ? LinearGradient(colors: [AppTheme.accentGold.withValues(alpha: 0.1), AppTheme.accentAmber.withValues(alpha: 0.1)])
                : null,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.accentGold.withValues(alpha: 0.2)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.military_tech_rounded, color: AppTheme.accentGold, size: 20),
                const SizedBox(width: 8),
                Text('$unlocked/${allBadges.length}',
                    style: const TextStyle(color: AppTheme.accentGold, fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: 1)),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 24),
          // Category filter pills
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final cat = categories[index];
                final isSelected = _selectedCategory == cat;
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedCategory = cat),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      decoration: BoxDecoration(
                        color: isSelected ? AppTheme.primaryColor.withValues(alpha: 0.1) : Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected ? AppTheme.primaryColor.withValues(alpha: 0.3) : Colors.black.withValues(alpha: 0.05),
                          width: 1.5
                        ),
                        boxShadow: [
                          if (isSelected) BoxShadow(color: AppTheme.primaryColor.withValues(alpha: 0.1), blurRadius: 10, offset: const Offset(0, 4)),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          cat.toUpperCase(),
                          style: TextStyle(
                            color: isSelected ? AppTheme.primaryColor : Colors.grey.shade500,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          // Badges grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.82,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
              ),
              itemCount: filteredBadges.length,
              itemBuilder: (context, index) {
                final badge = filteredBadges[index];
                return _BadgeCard(
                  badge: badge,
                  onTap: () => _showBadgeDetail(context, badge),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showBadgeDetail(BuildContext context, AppBadge badge) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.fromLTRB(28, 12, 28, 48),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(40)),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 30)],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 44, height: 5,
                decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(10)),
              ),
              const SizedBox(height: 48),
              Container(
                width: 120, height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: badge.isUnlocked 
                    ? LinearGradient(colors: [badge.levelColor, badge.levelColor.withValues(alpha: 0.7)])
                    : null,
                  color: badge.isUnlocked ? null : Colors.black.withValues(alpha: 0.05),
                  boxShadow: badge.isUnlocked ? [BoxShadow(color: badge.levelColor.withValues(alpha: 0.3), blurRadius: 25, spreadRadius: 5)] : null,
                ),
                child: Icon(badge.icon, color: badge.isUnlocked ? Colors.white : Colors.grey.shade400, size: 56),
              ),
              const SizedBox(height: 32),
              Text(badge.name, style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: 26, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: badge.levelColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: badge.levelColor.withValues(alpha: 0.2)),
                ),
                child: Text(badge.level.toUpperCase(), style: TextStyle(color: badge.levelColor, fontWeight: FontWeight.bold, fontSize: 11, letterSpacing: 1)),
              ),
              const SizedBox(height: 32),
              Text(badge.description, 
                style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7), fontSize: 16, height: 1.5), 
                textAlign: TextAlign.center),
              const SizedBox(height: 48),
              if (!badge.isUnlocked) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('MASTERY PROGRESS', style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4), fontWeight: FontWeight.bold, fontSize: 11, letterSpacing: 1.5)),
                    Text('${(badge.progress * 100).toInt()}%', style: TextStyle(color: badge.levelColor, fontWeight: FontWeight.bold, fontSize: 13)),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: badge.progress,
                    backgroundColor: Colors.black.withValues(alpha: 0.05),
                    valueColor: AlwaysStoppedAnimation<Color>(badge.levelColor),
                    minHeight: 10,
                  ),
                ),
              ],
              if (badge.isUnlocked)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(
                    color: AppTheme.successGreen.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppTheme.successGreen.withValues(alpha: 0.2)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.verified_rounded, color: AppTheme.successGreen, size: 24),
                      const SizedBox(width: 12),
                      const Text('PRESTIGE UNLOCKED', style: TextStyle(color: AppTheme.successGreen, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1)),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _BadgeCard extends StatelessWidget {
  final AppBadge badge;
  final VoidCallback? onTap;

  const _BadgeCard({required this.badge, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(32),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 15, offset: const Offset(0, 5)),
          ],
          border: Border.all(
            color: badge.isUnlocked ? badge.levelColor.withValues(alpha: 0.2) : Colors.black.withValues(alpha: 0.03),
            width: 1.5
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (badge.isUnlocked)
                    Container(
                      width: 50, height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [BoxShadow(color: badge.levelColor.withValues(alpha: 0.3), blurRadius: 15, spreadRadius: 2)],
                      ),
                    ),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: badge.isUnlocked ? badge.levelColor.withValues(alpha: 0.1) : Colors.grey.withValues(alpha: 0.05),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(badge.icon, color: badge.isUnlocked ? badge.levelColor : Colors.grey.shade400, size: 32),
                  ),
                  if (!badge.isUnlocked)
                    Positioned(
                      bottom: 0, right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                        child: Icon(Icons.lock_rounded, color: Colors.grey.shade400, size: 12),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              badge.name,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface,
                fontWeight: FontWeight.bold,
                fontSize: 13,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: badge.levelColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(badge.level.toUpperCase(), style: TextStyle(color: badge.levelColor, fontSize: 8, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
            ),
          ],
        ),
      ),
    );
  }
}
