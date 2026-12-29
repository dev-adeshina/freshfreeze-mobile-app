import 'package:freshfreeze/core/theme/app_colors.dart';
import 'package:freshfreeze/core/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/route_not_found_screen.dart';
import '../../core/widgets/section_header.dart';
import 'orders_screen.dart';

/// Order detail screen (UI-only, mock data).
///
/// Resolves the order from local mock data using the route parameter.
class OrderDetailScreen extends StatelessWidget {
  const OrderDetailScreen({required this.orderId, super.key});

  final String orderId;

  @override
  Widget build(BuildContext context) {
    OrderMock? order;
    for (final candidate in kMockOrders) {
      if (candidate.id == orderId) {
        order = candidate;
        break;
      }
    }

    if (order == null) {
      return const RouteNotFoundScreen();
    }

    return Scaffold(
      backgroundColor: AppColors.paleBlue,
      appBar: AppBar(title: Text(order.id)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            const SizedBox(height: 8),
            _SummaryCard(order: order),
            const SizedBox(height: 16),
            const SectionHeader(title: 'Status timeline'),
            const SizedBox(height: 8),
            const _Timeline(),
            const SizedBox(height: 16),
            const SectionHeader(title: 'Tracking summary'),
            const SizedBox(height: 8),
            const _TrackingSummary(),
            const SizedBox(height: 16),
            if (order.cancellationAvailable)
              const _CancellationInfo(),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.order});

  final OrderMock order;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(order.id, style: AppTypography.sectionTitle),
                const Spacer(),
                AppBadge(label: order.status),
              ],
            ),
            const SizedBox(height: 8),
            Text('Placed on ${order.placedOn}',
                style: AppTypography.supporting),
            const SizedBox(height: 4),
            Text('Total: ${order.total}',
                style: AppTypography.supporting),
          ],
        ),
      ),
    );
  }
}

class _Timeline extends StatelessWidget {
  const _Timeline();

  static const List<String> _stages = <String>[
    'Order placed',
    'Processing',
    'Out for delivery',
    'Delivered',
  ];

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            for (int i = 0; i < _stages.length; i++)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Icon(
                      i < 3 ? Icons.check_circle : Icons.radio_button_unchecked,
                      color: AppColors.primaryBlue,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Text(_stages[i]),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TrackingSummary extends StatelessWidget {
  const _TrackingSummary();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Courier: FreshFreeze Logistics'),
            SizedBox(height: 4),
            Text('Estimated delivery: Today, 2:00 PM'),
            SizedBox(height: 4),
            Text('Tracking reference: TRK-1024'),
          ],
        ),
      ),
    );
  }
}

class _CancellationInfo extends StatelessWidget {
  const _CancellationInfo();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(
          'Cancellation availability: informational only. No cancellation action is performed.',
          style: AppTypography.supporting,
        ),
      ),
    );
  }
}
