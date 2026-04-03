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
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(
        title: const Text('Badges'),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.accentGold.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.military_tech, color: AppTheme.accentGold, size: 18),
                const SizedBox(width: 4),
                Text('$unlocked/${allBadges.length}',
                    style: const TextStyle(color: AppTheme.accentGold, fontWeight: FontWeight.bold, fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Category filter chips
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final cat = categories[index];
                final isSelected = _selectedCategory == cat;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(cat),
                    selected: isSelected,
                    onSelected: (_) => setState(() => _selectedCategory = cat),
                    selectedColor: AppTheme.primaryColor,
                    backgroundColor: AppTheme.surfaceCard,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.white54,
                      fontWeight: FontWeight.w600,
                    ),
                    side: BorderSide.none,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          // Badges grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.85,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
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
      backgroundColor: AppTheme.surfaceCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40, height: 4,
                decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(2)),
              ),
              const SizedBox(height: 20),
              Container(
                width: 80, height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: badge.isUnlocked
                      ? LinearGradient(colors: [badge.levelColor, badge.levelColor.withValues(alpha: 0.5)])
                      : null,
                  color: badge.isUnlocked ? null : Colors.grey[800],
                  boxShadow: badge.isUnlocked ? [BoxShadow(color: badge.levelColor.withValues(alpha: 0.5), blurRadius: 20)] : null,
                ),
                child: Icon(badge.icon, color: Colors.white, size: 36),
              ),
              const SizedBox(height: 16),
              Text(badge.name, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: badge.levelColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(badge.level, style: TextStyle(color: badge.levelColor, fontWeight: FontWeight.bold, fontSize: 13)),
              ),
              const SizedBox(height: 12),
              Text(badge.description, style: const TextStyle(color: Colors.white70, fontSize: 14), textAlign: TextAlign.center),
              const SizedBox(height: 8),
              Text('Criteria: ${badge.criteria}', style: const TextStyle(color: Colors.white38, fontSize: 12)),
              const SizedBox(height: 16),
              if (!badge.isUnlocked) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: badge.progress,
                    backgroundColor: Colors.grey[700],
                    valueColor: AlwaysStoppedAnimation<Color>(badge.levelColor),
                    minHeight: 8,
                  ),
                ),
                const SizedBox(height: 8),
                Text('${(badge.progress * 100).toInt()}% complete', style: TextStyle(color: badge.levelColor, fontSize: 13)),
              ],
              if (badge.isUnlocked)
                const Text('✅ Unlocked!', style: TextStyle(color: Colors.green, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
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
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.surfaceCard,
          borderRadius: BorderRadius.circular(16),
          border: badge.isUnlocked
              ? Border.all(color: badge.levelColor.withValues(alpha: 0.4), width: 1.5)
              : Border.all(color: Colors.white10),
          boxShadow: badge.isUnlocked
              ? [BoxShadow(color: badge.levelColor.withValues(alpha: 0.1), blurRadius: 12)]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                if (badge.isUnlocked)
                  Container(
                    width: 54, height: 54,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [BoxShadow(color: badge.levelColor.withValues(alpha: 0.4), blurRadius: 12, spreadRadius: 2)],
                    ),
                  ),
                CircleAvatar(
                  radius: 26,
                  backgroundColor: badge.isUnlocked ? badge.levelColor.withValues(alpha: 0.3) : Colors.grey[800],
                  child: Icon(badge.icon, color: badge.isUnlocked ? badge.levelColor : Colors.grey[600], size: 26),
                ),
                if (!badge.isUnlocked)
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: Colors.black38,
                    child: const Icon(Icons.lock, color: Colors.white38, size: 18),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              badge.name,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: badge.isUnlocked ? Colors.white : Colors.white54,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: badge.levelColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(badge.level, style: TextStyle(color: badge.levelColor, fontSize: 11, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 8),
            if (!badge.isUnlocked)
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
        ),
      ),
    );
  }
}
