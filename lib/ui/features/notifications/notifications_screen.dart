import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_card.dart';

/// Notifications screen (UI-only, mock data).
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paleBlue,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: const [
            SizedBox(height: 8),
            Text('Notifications', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
            SizedBox(height: 16),
            _NotificationsList(),
            SizedBox(height: 16),
            _EmptyState(),
          ],
        ),
      ),
    );
  }
}

class NotificationMock {
  const NotificationMock({
    required this.title,
    required this.body,
    required this.time,
    required this.read,
    required this.category,
  });

  final String title;
  final String body;
  final String time;
  final bool read;
  final String category;
}

const List<NotificationMock> kMockNotifications = <NotificationMock>[
  NotificationMock(
    title: 'Order delivered',
    body: 'Your order FF-1019 has been delivered.',
    time: '2h ago',
    read: false,
    category: 'Orders',
  ),
  NotificationMock(
    title: 'Promo',
    body: 'Fresh discounts on frozen foods this week.',
    time: '1d ago',
    read: true,
    category: 'Promotions',
  ),
];

class _NotificationsList extends StatelessWidget {
  const _NotificationsList();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final n in kMockNotifications)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _NotificationCard(notification: n),
          ),
      ],
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({required this.notification});

  final NotificationMock notification;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 10,
              height: 10,
              margin: const EdgeInsets.only(top: 6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: notification.read
                    ? AppColors.secondaryText
                    : AppColors.primaryBlue,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          notification.title,
                          style: TextStyle(
                            fontWeight: notification.read
                                ? FontWeight.normal
                                : FontWeight.bold,
                          ),
                        ),
                      ),
                      AppBadge(label: notification.category),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(notification.body, style: AppTypography.supporting),
                  const SizedBox(height: 4),
                  Text(notification.time, style: AppTypography.supporting),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            Icon(Icons.notifications_none, size: 32),
            SizedBox(height: 8),
            Text('No notifications'),
          ],
        ),
      ),
    );
  }
}
