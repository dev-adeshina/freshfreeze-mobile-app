import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_image_container.dart';
import '../../core/widgets/section_header.dart';

/// Cart screen for the Fresh Freeze customer application.
///
/// This is a visual, UI-only screen inspired by the approved visual
/// references (docs/visual_representation/). All content uses clearly
/// identified mock data. No real API integration, business behaviour,
/// pricing calculations, cart operations or backend communication is
/// introduced in Unit 001.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paleBlue,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: const [
            SizedBox(height: 8),
            _CartHeader(),
            SizedBox(height: 16),
            _CartItemsSection(),
            SizedBox(height: 16),
            _IssueNotice(),
            SizedBox(height: 16),
            _CartSummary(),
            SizedBox(height: 16),
            _CheckoutControl(),
            SizedBox(height: 12),
            _SecurityReassurance(),
            SizedBox(height: 16),
            _EmptyCartExample(),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Mock data (UI-only, clearly identified as sample content)
// ---------------------------------------------------------------------------

class CartItemMock {
  const CartItemMock({
    required this.name,
    required this.subline,
    required this.quantity,
    required this.currentPrice,
    required this.oldPrice,
    required this.isPackage,
    required this.placeholderIcon,
  });

  final String name;
  final String subline;
  final String quantity;
  final String currentPrice;
  final String oldPrice;
  final bool isPackage;
  final IconData placeholderIcon;
}

const _cartItems = <CartItemMock>[
  CartItemMock(
    name: 'Chicken Laps',
    subline: '2kg • Bag',
    quantity: '1',
    currentPrice: '₦12,600',
    oldPrice: '₦13,500',
    isPackage: false,
    placeholderIcon: Icons.egg_alt,
  ),
  CartItemMock(
    name: 'Boneless Beef',
    subline: '3kg • Chilled',
    quantity: '1',
    currentPrice: '₦25,500',
    oldPrice: '₦27,000',
    isPackage: false,
    placeholderIcon: Icons.restaurant,
  ),
  CartItemMock(
    name: 'Owambe Pack',
    subline: 'Promotional package • 5 items',
    quantity: '1',
    currentPrice: '₦145,000',
    oldPrice: '₦170,000',
    isPackage: true,
    placeholderIcon: Icons.local_shipping,
  ),
];

// ---------------------------------------------------------------------------
// Header
// ---------------------------------------------------------------------------

class _CartHeader extends StatelessWidget {
  const _CartHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () {},
          child: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.secondaryText.withValues(alpha: 0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.chevron_left,
              color: AppColors.navy,
              size: 20,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            children: [
              Text(
                'Cart & Checkout',
                style: AppTypography.sectionTitle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 2),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.ac_unit,
                    color: AppColors.primaryBlue,
                    size: 11,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'FreshFreeze Ibadan',
                    style: AppTypography.supporting.copyWith(
                      fontSize: 10,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: () {},
          child: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.secondaryText.withValues(alpha: 0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.delete_outline,
              color: AppColors.navy,
              size: 18,
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Cart items section
// ---------------------------------------------------------------------------

class _CartItemsSection extends StatelessWidget {
  const _CartItemsSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Your Items',
          trailing: Text(
            '${_cartItems.length} items',
            style: AppTypography.supporting.copyWith(
              color: AppColors.primaryBlue,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 8),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _cartItems.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _CartItemCard(item: _cartItems[index]),
            );
          },
        ),
      ],
    );
  }
}

class _CartItemCard extends StatelessWidget {
  const _CartItemCard({required this.item});

  final CartItemMock item;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product thumbnail
          AppImageContainer(
            width: 84,
            height: 76,
            borderRadius: 8,
            placeholderIcon: item.placeholderIcon,
          ),
          const SizedBox(width: 12),
          // Name, subline, quantity controls
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        item.name,
                        style: AppTypography.productName.copyWith(fontSize: 14),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.delete_outline,
                      color: AppColors.secondaryText,
                      size: 16,
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text(
                      item.subline,
                      style: AppTypography.supporting.copyWith(fontSize: 10),
                    ),
                    if (item.isPackage) ...[
                      const SizedBox(width: 6),
                      AppBadge(
                        label: 'PACKAGE',
                        variant: AppBadgeVariant.info,
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 8),
                // Quantity stepper (visual affordance only)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.iceBlue,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.remove,
                        color: AppColors.secondaryText,
                        size: 16,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        item.quantity,
                        style: const TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.navy,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Icon(
                        Icons.add,
                        color: AppColors.primaryBlue,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          // Price and remove
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                item.currentPrice,
                style: AppTypography.productPrice.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                item.oldPrice,
                style: AppTypography.supporting.copyWith(
                  fontSize: 10,
                  decoration: TextDecoration.lineThrough,
                  color: AppColors.secondaryText,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Issue / notice presentation
// ---------------------------------------------------------------------------

class _IssueNotice extends StatelessWidget {
  const _IssueNotice();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info_outline,
            color: AppColors.primaryBlue,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Cart notice',
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryText,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Some item prices may have changed since they were added. '
                  'Review your cart before proceeding.',
                  style: AppTypography.supporting.copyWith(fontSize: 10),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Cart summary
// ---------------------------------------------------------------------------

class _CartSummary extends StatelessWidget {
  const _CartSummary();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Order summary',
          style: TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppColors.navy,
          ),
        ),
        const SizedBox(height: 8),
        // Subtotal row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Subtotal (${_cartItems.length} items)',
              style: AppTypography.supporting.copyWith(
                fontSize: 11,
                color: AppColors.secondaryText,
              ),
            ),
            Text(
              '₦183,100',
              style: const TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.navy,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        // Delivery fee row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Delivery Fee',
              style: AppTypography.supporting.copyWith(
                fontSize: 11,
                color: AppColors.secondaryText,
              ),
            ),
            Text(
              '₦1,000',
              style: const TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.navy,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Divider(height: 1, color: AppColors.border),
        const SizedBox(height: 8),
        // Total row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Order Total',
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.navy,
              ),
            ),
            Text(
              '₦184,100',
              style: const TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryBlue,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Checkout / continuation control (non-operational visual affordance)
// ---------------------------------------------------------------------------

class _CheckoutControl extends StatelessWidget {
  const _CheckoutControl();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 42,
      child: AppButton(
        label: 'Place Order',
        onPressed: null,
        icon: Icons.arrow_forward,
      ),
    );
  }
}

class _SecurityReassurance extends StatelessWidget {
  const _SecurityReassurance();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(
          Icons.shield_outlined,
          color: AppColors.primaryBlue,
          size: 14,
        ),
        const SizedBox(width: 6),
        Text(
          'Secure checkout • Freshness guaranteed',
          style: AppTypography.supporting.copyWith(
            fontSize: 10,
            color: AppColors.secondaryText,
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Empty cart state example
// ---------------------------------------------------------------------------

class _EmptyCartExample extends StatelessWidget {
  const _EmptyCartExample();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          const Icon(
            Icons.shopping_cart_outlined,
            color: AppColors.secondaryText,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Empty cart state',
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryText,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Your cart is empty. Add items from the catalogue or '
                  'promotional packages.',
                  style: AppTypography.supporting.copyWith(fontSize: 10),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
