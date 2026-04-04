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
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('Activities & Events', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface)),
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: Theme.of(context).colorScheme.onSurface),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Premium Achievement Levels ───────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(40),
                boxShadow: [
                  BoxShadow(color: AppTheme.primaryColor.withValues(alpha: 0.3), blurRadius: 30, offset: const Offset(0, 15)),
                ],
              ),
              child: Column(
                children: [
                  const Text('PRESTIGE LADDER', 
                    style: TextStyle(color: Colors.white60, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 3)),
                  const SizedBox(height: 32),
                  ...levelDescriptions.entries.map((e) {
                    final colors = {
                      'Participation': AppTheme.bronzeColor,
                      'Active': AppTheme.silverColor,
                      'Finalist': AppTheme.goldColor,
                      'Winner': AppTheme.diamondColor,
                      'Multi-winner': AppTheme.platinumColor,
                    };
                    final color = colors[e.key]!;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.1), shape: BoxShape.circle),
                            child: Icon(Icons.auto_awesome_rounded, color: color, size: 20),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(e.key.toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 0.5)),
                                Text(e.value, style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 11, fontWeight: FontWeight.w500)),
                              ],
                            ),
                          ),
                          const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white24, size: 12),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 32),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('📅 LIVE EVENTS', 
                  style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5), fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                TextButton(onPressed: () {}, child: Text('See All', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold))),
              ],
            ),
            SizedBox(height: 16),

            ...events.map((event) => _EventListItem(event: event)),
            SizedBox(height: 40),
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
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 15, offset: const Offset(0, 5)),
        ],
        border: widget.event.isFeatured
            ? Border.all(color: AppTheme.accentGold.withValues(alpha: 0.3), width: 2)
            : Border.all(color: Colors.black.withValues(alpha: 0.01)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _buildTag(widget.event.level, widget.event.levelColor),
              SizedBox(width: 8),
              _buildTag(widget.event.category, Colors.grey.shade500, isOutline: true),
              const Spacer(),
              if (widget.event.isFeatured)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: AppTheme.accentGold.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    children: [
                      Icon(Icons.star, color: AppTheme.accentGold, size: 14),
                      SizedBox(width: 4),
                      Text('Featured', style: TextStyle(color: AppTheme.accentGold, fontSize: 10, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
            ],
          ),
          SizedBox(height: 16),
          Text(widget.event.title, 
              style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 6),
          Text(widget.event.description, 
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14, height: 1.4)),
          SizedBox(height: 20),
          Row(
            children: [
              _buildMetaInfo(Icons.calendar_today, widget.event.date),
              SizedBox(width: 16),
              _buildMetaInfo(Icons.people_outline, '${widget.event.participants} participants'),
              const Spacer(),
              _buildJoinButton(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTag(String text, Color color, {bool isOutline = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isOutline ? Colors.transparent : color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: isOutline ? Border.all(color: color.withValues(alpha: 0.2)) : null,
      ),
      child: Text(text, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildMetaInfo(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey, size: 14),
        SizedBox(width: 6),
        Text(text, style: TextStyle(color: Colors.grey.shade600, fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildJoinButton() {
    return InkWell(
      onTap: () => setState(() => _isJoined = !_isJoined),
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        decoration: BoxDecoration(
          color: _isJoined ? AppTheme.successGreen.withValues(alpha: 0.1) : AppTheme.primaryColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            if (!_isJoined)
              BoxShadow(color: AppTheme.primaryColor.withValues(alpha: 0.2), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: Text(
          _isJoined ? '✓ JOINED' : 'JOIN NOW',
          style: TextStyle(
            color: _isJoined ? AppTheme.successGreen : Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 12,
            letterSpacing: 1.1,
          ),
        ),
      ),
    );
  }
}
