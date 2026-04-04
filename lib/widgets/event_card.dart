import 'package:flutter/material.dart';
import '../models/event.dart';
import '../constants/app_theme.dart';

class EventCard extends StatefulWidget {
  final Event event;

  const EventCard({super.key, required this.event});

  @override
  State<EventCard> createState() => _EventCardState();
}

class _EventCardState extends State<EventCard> {
  late bool _isJoined;

  @override
  void initState() {
    super.initState();
    _isJoined = widget.event.isJoined;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF16213E),
        borderRadius: BorderRadius.circular(16),
        border: widget.event.isFeatured
            ? Border.all(color: AppTheme.accentGold.withValues(alpha: 0.5), width: 1.5)
            : Border.all(color: Colors.white10),
        boxShadow: widget.event.isFeatured
            ? [
                BoxShadow(
                  color: AppTheme.accentGold.withValues(alpha: 0.1),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: widget.event.levelColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: widget.event.levelColor.withValues(alpha: 0.4)),
                ),
                child: Text(
                  widget.event.level,
                  style: TextStyle(
                    color: widget.event.levelColor,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (widget.event.isFeatured)
                Icon(Icons.star, color: AppTheme.accentGold, size: 18),
            ],
          ),
          SizedBox(height: 10),
          Text(
            widget.event.title,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurface,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 6),
          Text(
            widget.event.description,
            style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6), fontSize: 11),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.calendar_today, color: Colors.white38, size: 13),
              SizedBox(width: 4),
              Text(
                widget.event.date,
                style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6), fontSize: 12),
              ),
              const Spacer(),
              Icon(Icons.people, color: Colors.white38, size: 13),
              SizedBox(width: 4),
              Text(
                '${widget.event.participants}',
                style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6), fontSize: 12),
              ),
            ],
          ),
          SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  _isJoined = !_isJoined;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _isJoined
                    ? Colors.green.withValues(alpha: 0.2)
                    : AppTheme.primaryColor,
                foregroundColor: _isJoined ? Colors.green : Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: _isJoined
                      ? BorderSide(color: Colors.green.withValues(alpha: 0.5))
                      : BorderSide.none,
                ),
              ),
              child: Text(
                _isJoined ? '✓ Joined' : 'Join',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
