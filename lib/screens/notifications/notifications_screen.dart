import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../models/mock_data.dart';
import '../../models/notification.dart';
import '../../widgets/glassmorphism.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final today = MockData.notifications
        .where((n) => DateTime.now().difference(n.createdAt).inHours < 12)
        .toList();
    final earlier = MockData.notifications
        .where((n) => DateTime.now().difference(n.createdAt).inHours >= 12)
        .toList();

    return Scaffold(
      backgroundColor: LumiaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const GradientText('Notifications',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {},
            child: Text('Clear', style: TextStyle(color: LumiaColors.primary, fontSize: 13)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          if (today.isNotEmpty) ...[
            _sectionTitle('Today'),
            ...today.map((n) => _NotificationTile(notification: n)),
          ],
          if (earlier.isNotEmpty) ...[
            _sectionTitle('Earlier'),
            ...earlier.map((n) => _NotificationTile(notification: n)),
          ],
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) => Padding(
        padding: const EdgeInsets.fromLTRB(4, 12, 0, 8),
        child: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16)),
      );
}

class _NotificationTile extends StatelessWidget {
  final LumiaNotification notification;
  const _NotificationTile({required this.notification});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      opacity: 0.05,
      borderColor: _borderColor,
      child: Row(children: [
        Container(
          width: 44, height: 44,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: _iconBgColor.withValues(alpha: 0.15),
          ),
          child: Center(child: Text(notification.icon, style: const TextStyle(fontSize: 20))),
        ),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(notification.title,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14)),
          const SizedBox(height: 2),
          Text(notification.body, style: TextStyle(color: LumiaColors.grey, fontSize: 12)),
          const SizedBox(height: 4),
          Text(_timeAgo(notification.createdAt),
              style: TextStyle(color: LumiaColors.grey.withValues(alpha: 0.6), fontSize: 10)),
        ])),
      ]),
    );
  }

  Color get _iconBgColor {
    switch (notification.type) {
      case NotificationType.screenshotTaken:
        return LumiaColors.warning;
      case NotificationType.streakExpiring:
      case NotificationType.streakLost:
        return LumiaColors.streakOrange;
      case NotificationType.snapReplayed:
        return LumiaColors.secondary;
      case NotificationType.snapOpened:
        return LumiaColors.success;
      case NotificationType.friendRequest:
        return LumiaColors.primary;
      case NotificationType.newSnap:
        return LumiaColors.accent;
    }
  }

  Color get _borderColor {
    if (notification.type == NotificationType.screenshotTaken) {
      return LumiaColors.warning.withValues(alpha: 0.3);
    }
    if (notification.type == NotificationType.streakExpiring) {
      return LumiaColors.streakOrange.withValues(alpha: 0.3);
    }
    return Colors.white.withValues(alpha: 0.08);
  }

  String _timeAgo(DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }
}
