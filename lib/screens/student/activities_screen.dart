import 'package:flutter/material.dart';
import '../../constants/app_theme.dart';
import '../../services/mock_data_service.dart';
import '../../models/event.dart';

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final events = MockDataService.getMockEvents();
    final levelDescriptions = {
      'Participation': 'Bronze badge awarded',
      'Active': 'Silver badge awarded',
      'Finalist': 'Gold badge awarded',
      'Winner': 'Diamond badge awarded',
      'Multi-winner': 'Platinum badge awarded',
    };

    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(title: const Text('Activities & Hackathons')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Participation levels
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.surfaceCard,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('🏆 Achievement Levels',
                      style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  ...levelDescriptions.entries.map((e) {
                    final colors = {
                      'Participation': AppTheme.bronzeColor,
                      'Active': AppTheme.silverColor,
                      'Finalist': AppTheme.goldColor,
                      'Winner': AppTheme.diamondColor,
                      'Multi-winner': AppTheme.platinumColor,
                    };
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Container(
                            width: 10, height: 10,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: colors[e.key],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(e.key, style: TextStyle(color: colors[e.key], fontWeight: FontWeight.bold, fontSize: 13)),
                          const SizedBox(width: 8),
                          Text('→ ${e.value}', style: const TextStyle(color: Colors.white54, fontSize: 12)),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 20),

            const Text('📅 All Events',
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            ...events.map((event) => _EventListItem(event: event)),
          ],
        ),
      ),
    );
  }
}

class _EventListItem extends StatefulWidget {
  final Event event;
  const _EventListItem({required this.event});

  @override
  State<_EventListItem> createState() => _EventListItemState();
}

class _EventListItemState extends State<_EventListItem> {
  late bool _isJoined;

  @override
  void initState() {
    super.initState();
    _isJoined = widget.event.isJoined;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: widget.event.isFeatured
            ? Border.all(color: AppTheme.accentGold.withValues(alpha: 0.4), width: 1.5)
            : Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: widget.event.levelColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(widget.event.level,
                    style: TextStyle(color: widget.event.levelColor, fontSize: 11, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(widget.event.category,
                    style: const TextStyle(color: Colors.white54, fontSize: 11)),
              ),
              if (widget.event.isFeatured) ...[
                const Spacer(),
                const Icon(Icons.star, color: AppTheme.accentGold, size: 18),
                const SizedBox(width: 4),
                const Text('Featured', style: TextStyle(color: AppTheme.accentGold, fontSize: 11, fontWeight: FontWeight.bold)),
              ],
            ],
          ),
          const SizedBox(height: 10),
          Text(widget.event.title,
              style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(widget.event.description,
              style: const TextStyle(color: Colors.white54, fontSize: 13)),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.calendar_today, color: Colors.white38, size: 14),
              const SizedBox(width: 6),
              Text(widget.event.date, style: const TextStyle(color: Colors.white54, fontSize: 13)),
              const SizedBox(width: 16),
              const Icon(Icons.people, color: Colors.white38, size: 14),
              const SizedBox(width: 6),
              Text('${widget.event.participants} participants',
                  style: const TextStyle(color: Colors.white54, fontSize: 13)),
              const Spacer(),
              ElevatedButton(
                onPressed: () => setState(() => _isJoined = !_isJoined),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isJoined ? Colors.green.withValues(alpha: 0.2) : AppTheme.primaryColor,
                  foregroundColor: _isJoined ? Colors.green : Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: _isJoined ? BorderSide(color: Colors.green.withValues(alpha: 0.5)) : BorderSide.none,
                  ),
                ),
                child: Text(_isJoined ? '✓ Joined' : 'Join', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
