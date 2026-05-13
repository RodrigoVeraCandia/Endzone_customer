import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_spacing.dart';
import '../../../theme/app_text_styles.dart';

class _AppNotification {
  final String id;
  final _NotifType type;
  final String trackingId;
  final String message;
  final String timeAgo;
  bool read;

  _AppNotification({
    required this.id,
    required this.type,
    required this.trackingId,
    required this.message,
    required this.timeAgo,
    this.read = false,
  });
}

enum _NotifType { arrived, expiringSoon, returnProcessed }

final _mockNotifications = [
  _AppNotification(
    id: '1',
    type: _NotifType.arrived,
    trackingId: 'TRK-20240119-003',
    message: 'Your package has arrived at Endzone and is ready for pickup.',
    timeAgo: '2 hours ago',
  ),
  _AppNotification(
    id: '2',
    type: _NotifType.expiringSoon,
    trackingId: 'TRK-20240118-002',
    message: 'Reminder: this package expires tomorrow. Pick it up to avoid a return.',
    timeAgo: '5 hours ago',
  ),
  _AppNotification(
    id: '3',
    type: _NotifType.arrived,
    trackingId: 'TRK-20240115-001',
    message: 'Your package has arrived at Endzone and is ready for pickup.',
    timeAgo: '2 days ago',
    read: true,
  ),
];

class NotificationBell extends StatefulWidget {
  const NotificationBell({super.key});

  @override
  State<NotificationBell> createState() => _NotificationBellState();
}

class _NotificationBellState extends State<NotificationBell> {
  final List<_AppNotification> _notifications = _mockNotifications;

  int get _unreadCount => _notifications.where((n) => !n.read).length;

  void _markAllRead() {
    setState(() {
      for (final n in _notifications) {
        n.read = true;
      }
    });
  }

  void _showPanel(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setModalState) => _NotificationSheet(
          notifications: _notifications,
          onMarkAllRead: () {
            _markAllRead();
            setModalState(() {});
            setState(() {});
          },
          onReadOne: (id) {
            setState(() {
              _notifications.firstWhere((n) => n.id == id).read = true;
            });
            setModalState(() {});
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final count = _unreadCount;
    return GestureDetector(
      onTap: () => _showPanel(context),
      child: Padding(
        padding: const EdgeInsets.only(right: AppSpacing.s4),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            const Icon(Icons.notifications_outlined, color: AppColors.white, size: 26),
            if (count > 0)
              Positioned(
                top: -4,
                right: -4,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: const BoxDecoration(
                    color: AppColors.orange,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '$count',
                      style: AppTextStyles.labelSmall.copyWith(
                        color: AppColors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _NotificationSheet extends StatelessWidget {
  final List<_AppNotification> notifications;
  final VoidCallback onMarkAllRead;
  final void Function(String id) onReadOne;

  const _NotificationSheet({
    required this.notifications,
    required this.onMarkAllRead,
    required this.onReadOne,
  });

  @override
  Widget build(BuildContext context) {
    final unread = notifications.where((n) => !n.read).length;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppSpacing.radiusLarge)),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.s4,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: AppSpacing.s2),
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.outlineVariant,
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            ),
          ),
          const SizedBox(height: AppSpacing.s4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text('Notifications', style: AppTextStyles.titleMedium),
                    if (unread > 0) ...[
                      const SizedBox(width: AppSpacing.s2),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.s2,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.orange,
                          borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                        ),
                        child: Text(
                          '$unread new',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.white,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                if (unread > 0)
                  GestureDetector(
                    onTap: onMarkAllRead,
                    child: Text(
                      'Mark all as read',
                      style: AppTextStyles.labelMedium.copyWith(color: AppColors.primary),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s3),
          const Divider(height: 1, color: AppColors.outlineVariant),
          ...notifications.map((n) => _NotifTile(
                notification: n,
                onTap: () => onReadOne(n.id),
              )),
          const SizedBox(height: AppSpacing.s2),
        ],
      ),
    );
  }
}

class _NotifTile extends StatelessWidget {
  final _AppNotification notification;
  final VoidCallback onTap;

  const _NotifTile({required this.notification, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isExpiring = notification.type == _NotifType.expiringSoon;
    final iconColor = isExpiring ? AppColors.orange : AppColors.primary;
    final icon = isExpiring ? Icons.warning_amber_rounded : Icons.inventory_2_outlined;

    return InkWell(
      onTap: onTap,
      child: Container(
        color: notification.read ? null : AppColors.primarySky.withValues(alpha: 0.4),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s4,
          vertical: AppSpacing.s3,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: AppSpacing.s3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        notification.trackingId,
                        style: AppTextStyles.labelMedium,
                      ),
                      Text(
                        notification.timeAgo,
                        style: AppTextStyles.labelSmall.copyWith(color: AppColors.greyLight),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    notification.message,
                    style: AppTextStyles.bodySmall.copyWith(color: AppColors.greyDesc),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (!notification.read)
              Padding(
                padding: const EdgeInsets.only(left: AppSpacing.s2, top: 4),
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
