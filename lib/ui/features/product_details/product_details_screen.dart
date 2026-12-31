import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/route_not_found_screen.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_image_container.dart';
import 'view_models/product_details_view_model.dart';

import 'package:freshfreeze/data/models/product.dart';
import 'package:freshfreeze/data/models/product_option.dart';
import 'package:freshfreeze/data/repositories/product_repository.dart';

/// Product details screen for the Fresh Freeze customer application.
///
/// Product variation, pack-size selection, and quantity controls are driven
/// by [ProductDetailsViewModel] through Provider. No cart or backend
/// behaviour is introduced.
class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({
    super.key,
    required this.productId,
    this.variations,
    this.initialVariationId,
    this.initialPackSizeId,
  });

  final String productId;

  /// Optional illustrative/approved variation data override for tests.
  /// Production uses the product's configured variations from
  /// [ProductRepository].
  final List<ProductVariation>? variations;
  final String? initialVariationId;
  final String? initialPackSizeId;

  @override
  Widget build(BuildContext context) {
    final product = ProductRepository.findById(productId);
    if (product == null) {
      return const RouteNotFoundScreen();
    }
    return ChangeNotifierProvider<ProductDetailsViewModel>(
      create: (_) => ProductDetailsViewModel(
        variations: variations ?? product.variations,
        initialVariationId: initialVariationId,
        initialPackSizeId: initialPackSizeId,
      ),
      child: _ProductDetailsScreenBody(product: product),
    );
  }
}

class _ProductDetailsScreenBody extends StatelessWidget {
  const _ProductDetailsScreenBody({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paleBlue,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            const SizedBox(height: 8),
            const _ProductHero(),
            const SizedBox(height: 16),
            _ProductIdentityPanel(product: product),
            const SizedBox(height: 16),
            const _ProductOptionsSection(),
            const SizedBox(height: 16),
            const _AssuranceRow(),
            const SizedBox(height: 16),
            const _DescriptionSection(),
            const SizedBox(height: 16),
            const _RelatedProductsSection(),
            const SizedBox(height: 24),
            const _PurchaseBar(),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Mock data (UI-only, clearly identified as sample content)
// ---------------------------------------------------------------------------

class _RelatedProductMock {
  const _RelatedProductMock({
    required this.name,
    required this.detail,
    required this.price,
  });
  final String name;
  final String detail;
  final String price;
}

const _relatedProducts = <_RelatedProductMock>[
  _RelatedProductMock(
    name: 'Frozen Chicken',
    detail: 'Whole • 1.5kg',
    price: '₦4,200',
  ),
  _RelatedProductMock(
    name: 'Frozen Shrimp',
    detail: 'Peeled • 500g',
    price: '₦9,800',
  ),
  _RelatedProductMock(
    name: 'Mixed Vegetables',
    detail: '500g Pack',
    price: '₦2,500',
  ),
];

// ---------------------------------------------------------------------------
// Segment 01 — Product photograph and image controls
// ---------------------------------------------------------------------------

class _ProductHero extends StatelessWidget {
  const _ProductHero();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            // Hero product photograph (full width, upper portion of screen)
            AppImageContainer(
              width: double.infinity,
              height: 320,
              borderRadius: 0,
              placeholderIcon: Icons.restaurant,
            ),
            // Back button (upper-left)
            Positioned(
              top: 12,
              left: 12,
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: _CircularControlButton(
                  icon: Icons.chevron_left,
                  onPressed: null,
                ),
              ),
            ),
            // Favourite button (upper-right)
            Positioned(
              top: 12,
              right: 84,
              child: _CircularControlButton(
                icon: Icons.favorite_border,
                onPressed: null,
              ),
            ),
            // Cart button with badge (upper-right)
            Positioned(top: 12, right: 12, child: _CartControlButton()),
            // Freshness Guaranteed label (lower-left over image)
            Positioned(
              bottom: 12,
              left: 12,
              child: _FreshnessGuaranteedLabel(),
            ),
            // Image pagination dots + camera control (lower-right over image)
            Positioned(bottom: 12, right: 12, child: _ImageControls()),
          ],
        ),
      ],
    );
  }
}

class _CircularControlButton extends StatelessWidget {
  const _CircularControlButton({required this.icon, this.onPressed});

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: Icon(icon, color: AppColors.navy, size: 20),
    );
  }
}

class _CartControlButton extends StatelessWidget {
  const _CartControlButton();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _CircularControlButton(icon: Icons.shopping_cart, onPressed: null),
        Positioned(
          right: 2,
          top: 2,
          child: Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              color: AppColors.primaryBlue,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.white, width: 1.5),
            ),
            child: const Center(
              child: Text(
                '2',
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 8,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _FreshnessGuaranteedLabel extends StatelessWidget {
  const _FreshnessGuaranteedLabel();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.secondaryText.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: AppColors.iceBlue,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Icon(
                Icons.ac_unit,
                color: AppColors.primaryBlue,
                size: 10,
              ),
            ),
          ),
          const SizedBox(width: 6),
          const Text(
            'FRESHNESS GUARANTEED',
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 8,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryBlue,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(width: 6),
          const Text(
            '-18°C',
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 8,
              fontWeight: FontWeight.w400,
              color: AppColors.secondaryText,
            ),
          ),
        ],
      ),
    );
  }
}

class _ImageControls extends StatelessWidget {
  const _ImageControls();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Pagination dots
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (index) {
            return Container(
              width: 6,
              height: 6,
              margin: const EdgeInsets.only(right: 4),
              decoration: BoxDecoration(
                color: index == 0
                    ? AppColors.primaryBlue
                    : AppColors.secondaryText.withValues(alpha: 0.3),
                shape: BoxShape.circle,
              ),
            );
          }),
        ),
        const SizedBox(width: 8),
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.camera_alt,
            color: AppColors.secondaryText,
            size: 18,
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Segment 02 — Product identity and pricing panel
// ---------------------------------------------------------------------------

class _ProductIdentityPanel extends StatelessWidget {
  const _ProductIdentityPanel({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category and rating row
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.iceBlue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.ac_unit,
                      color: AppColors.primaryBlue,
                      size: 12,
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'FROZEN MEAT',
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryBlue,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              _RatingDisplay(),
            ],
          ),
          const SizedBox(height: 10),
          // Product name and price
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: Text(
                  product.name,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navy,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                product.price,
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primaryBlue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Product attributes line
          Text(
            product.detail,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 10,
              fontWeight: FontWeight.w400,
              color: AppColors.secondaryText,
            ),
          ),
          const SizedBox(height: 8),
          // Availability and delivery
          Row(
            children: [
              const Icon(
                Icons.check_circle,
                color: AppColors.successGreen,
                size: 14,
              ),
              const SizedBox(width: 4),
              Text(
                product.available ? 'In Stock' : 'Unavailable',
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  color: AppColors.successGreen,
                ),
              ),
              const SizedBox(width: 10),
              Container(width: 2, height: 10, color: AppColors.border),
              const SizedBox(width: 10),
              const Text(
                'Same-day delivery in Ibadan',
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 9,
                  fontWeight: FontWeight.w400,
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

class _RatingDisplay extends StatelessWidget {
  const _RatingDisplay();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.star, color: Color(0xFFF4C542), size: 14),
        const SizedBox(width: 2),
        const Text(
          '4.8',
          style: TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: AppColors.navy,
          ),
        ),
        const SizedBox(width: 4),
        const Text(
          '(124 reviews)',
          style: TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 10,
            fontWeight: FontWeight.w400,
            color: AppColors.secondaryText,
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Segment 03 — Product options / quantity
// ---------------------------------------------------------------------------

class _ProductOptionsSection extends StatelessWidget {
  const _ProductOptionsSection();

  static const TextStyle _headingStyle = TextStyle(
    fontFamily: AppTypography.fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.navy,
  );

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ProductDetailsViewModel>();
    final availableVariations = viewModel.variations
        .where((v) => v.available)
        .toList(growable: false);

    if (availableVariations.isEmpty) {
      return const _QuantityStepper();
    }

    final availablePackSizes = viewModel.selectedVariation == null
        ? const <PackSize>[]
        : viewModel.availablePackSizes
              .where((p) => p.available)
              .toList(growable: false);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Select Variation', style: _headingStyle),
            const _QuantityStepper(),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 48,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: availableVariations.length,
            itemBuilder: (context, index) {
              final variation = availableVariations[index];
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: _OptionChip(
                  label: variation.name,
                  selected: viewModel.selectedVariation?.id == variation.id,
                  onTap: () => viewModel.selectVariation(variation.id),
                ),
              );
            },
          ),
        ),
        if (availablePackSizes.isNotEmpty) ...[
          const SizedBox(height: 16),
          const Text('Select Pack Size', style: _headingStyle),
          const SizedBox(height: 12),
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: availablePackSizes.length,
              itemBuilder: (context, index) {
                final packSize = availablePackSizes[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: _OptionChip(
                    label: packSize.label,
                    selected: viewModel.selectedPackSize?.id == packSize.id,
                    onTap: () => viewModel.selectPackSize(packSize.id),
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }
}

class _QuantityStepper extends StatelessWidget {
  const _QuantityStepper();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ProductDetailsViewModel>();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.iceBlue,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StepperButton(
            icon: Icons.remove,
            isActive: viewModel.canDecrease,
            onPressed: viewModel.canDecrease
                ? viewModel.decreaseQuantity
                : null,
          ),
          const SizedBox(width: 8),
          Text(
            '${viewModel.quantity}',
            style: const TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(width: 8),
          const Text(
            'kg',
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 11,
              fontWeight: FontWeight.w400,
              color: AppColors.secondaryText,
            ),
          ),
          const SizedBox(width: 8),
          _StepperButton(
            icon: Icons.add,
            isActive: viewModel.canIncrease,
            onPressed: viewModel.canIncrease
                ? viewModel.increaseQuantity
                : null,
          ),
        ],
      ),
    );
  }
}

class _StepperButton extends StatelessWidget {
  const _StepperButton({
    required this.icon,
    required this.isActive,
    this.onPressed,
  });

  final IconData icon;
  final bool isActive;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.primaryBlue
              : AppColors.secondaryText.withValues(alpha: 0.2),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.white, size: 14),
      ),
    );
  }
}

class _OptionChip extends StatelessWidget {
  const _OptionChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minWidth: 56, maxWidth: 160),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        height: 48,
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryBlue : AppColors.white,
          borderRadius: BorderRadius.circular(11),
          border: selected ? null : Border.all(color: AppColors.border),
        ),
        child: Center(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 13,
              fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
              color: selected ? AppColors.white : AppColors.navy,
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Segment 04 — Product assurance row
// ---------------------------------------------------------------------------

class _AssuranceRow extends StatelessWidget {
  const _AssuranceRow();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        children: [
          _AssuranceGroup(
            icon: Icons.ac_unit,
            title: 'Deep Frozen',
            subtitle: '-18°C Storage',
          ),
          _AssuranceDivider(),
          _AssuranceGroup(
            icon: Icons.local_shipping,
            title: 'Fast Delivery',
            subtitle: 'Within Ibadan',
          ),
          _AssuranceDivider(),
          _AssuranceGroup(
            icon: Icons.shield,
            title: 'Quality Checked',
            subtitle: '100% Fresh',
          ),
        ],
      ),
    );
  }
}

class _AssuranceGroup extends StatelessWidget {
  const _AssuranceGroup({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, color: AppColors.primaryBlue, size: 20),
          const SizedBox(width: 6),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(height: 1),
              Text(
                subtitle,
                style: const TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 8,
                  fontWeight: FontWeight.w400,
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

class _AssuranceDivider extends StatelessWidget {
  const _AssuranceDivider();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 20, color: AppColors.border);
  }
}

// ---------------------------------------------------------------------------
// Segment 05 — Description
// ---------------------------------------------------------------------------

class _DescriptionSection extends StatelessWidget {
  const _DescriptionSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Description',
          style: TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: AppColors.navy,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Premium boneless beef, freshly cut and flash-frozen to lock in natural juices and nutrients. Perfect for grilling, stir-fry, stews and everyday cooking. Sourced from trusted local suppliers.',
          style: TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 11,
            fontWeight: FontWeight.w400,
            color: AppColors.secondaryText,
            height: 1.45,
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Segment 06 — Related Products
// ---------------------------------------------------------------------------

class _RelatedProductsSection extends StatelessWidget {
  const _RelatedProductsSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Related Products',
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.navy,
              ),
            ),
            Text(
              'See All',
              style: AppTypography.supporting.copyWith(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryBlue,
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: AppColors.primaryBlue,
              size: 16,
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _relatedProducts.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: 10),
                child: _RelatedProductCard(product: _relatedProducts[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _RelatedProductCard extends StatelessWidget {
  const _RelatedProductCard({required this.product});

  final _RelatedProductMock product;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product photograph
          Expanded(
            child: AppImageContainer(
              width: double.infinity,
              height: double.infinity,
              borderRadius: 10,
              placeholderIcon: Icons.restaurant,
            ),
          ),
          // Product information
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: AppColors.navy,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  product.detail,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 8,
                    fontWeight: FontWeight.w400,
                    color: AppColors.secondaryText,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        product.price,
                        style: const TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primaryBlue,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlue,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.add,
                        color: AppColors.white,
                        size: 12,
                      ),
                    ),
                  ],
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
// Segment 07 — Sticky purchase bar
// ---------------------------------------------------------------------------

class _PurchaseBar extends StatelessWidget {
  const _PurchaseBar();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      child: Row(
        children: [
          // Left quick-cart control
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(11),
              border: Border.all(color: AppColors.primaryBlue),
            ),
            child: const Icon(
              Icons.shopping_cart,
              color: AppColors.primaryBlue,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          // Main Add to Cart button
          Expanded(
            child: AppButton(
              label: 'Add to Cart',
              icon: Icons.shopping_cart,
              onPressed: null,
            ),
          ),
        ],
      ),
    );
  }
}
