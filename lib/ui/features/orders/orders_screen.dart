import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_card.dart';
import 'order_detail_screen.dart';

/// Orders history screen for Fresh Freeze (UI-only, mock data).
class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paleBlue,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: const [
            SizedBox(height: 8),
            _Header(),
            SizedBox(height: 16),
            _LoadingStateExample(),
            SizedBox(height: 16),
            _OrdersList(),
            SizedBox(height: 16),
            _EmptyStateExample(),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Text('Orders', style: AppTypography.sectionTitle);
  }
}

// Mock data (UI-only, clearly identified as sample content)
class OrderMock {
  const OrderMock({
    required this.id,
    required this.status,
    required this.total,
    required this.placedOn,
    required this.cancellationAvailable,
  });

  final String id;
  final String status;
  final String total;
  final String placedOn;
  final bool cancellationAvailable;
}

const List<OrderMock> kMockOrders = <OrderMock>[
  OrderMock(
    id: 'FF-1024',
    status: 'Out for delivery',
    total: '₦12,500',
    placedOn: '28 Dec 2026',
    cancellationAvailable: false,
  ),
  OrderMock(
    id: 'FF-1019',
    status: 'Delivered',
    total: '₦8,200',
    placedOn: '24 Dec 2026',
    cancellationAvailable: false,
  ),
];

class _OrdersList extends StatelessWidget {
  const _OrdersList();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final order in kMockOrders)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _OrderCard(order: order),
          ),
      ],
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order});

  final OrderMock order;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => OrderDetailScreen(order: order),
            ),
          );
        },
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
              if (order.cancellationAvailable) ...[
                const SizedBox(height: 8),
                Text(
                  'Cancellation available',
                  style: AppTypography.supporting,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _LoadingStateExample extends StatelessWidget {
  const _LoadingStateExample();

  @override
  Widget build(BuildContext context) {
    return AppCard(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text('Loading orders…'),
          ),
    );
  }
}

class _EmptyStateExample extends StatelessWidget {
  const _EmptyStateExample();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            Icon(Icons.receipt_long_outlined, size: 32),
            SizedBox(height: 8),
            Text('No orders yet'),
          ],
        ),
      ),
    );
  }
}
