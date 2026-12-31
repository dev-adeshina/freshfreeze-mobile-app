import 'package:freshfreeze/core/theme/app_colors.dart';
import 'package:freshfreeze/core/theme/app_typography.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_image_container.dart';
import '../../core/widgets/route_not_found_screen.dart';
import '../../core/widgets/section_header.dart';
import 'view_models/package_expansion_view_model.dart';
import 'view_models/package_selection_view_model.dart';

/// Promotional packages listing screen for the Fresh Freeze customer
/// application.
///
/// This is a visual, UI-only screen inspired by the approved visual
/// references (docs/visual_representation/). All content uses clearly
/// identified mock data. No real API integration, business behaviour,
/// package eligibility, pricing calculations, cart operations or backend
/// communication is introduced in Unit 001.
class PromotionalPackagesScreen extends StatelessWidget {
  const PromotionalPackagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<PackageExpansionViewModel>(
      create: (_) => PackageExpansionViewModel(),
      child: Scaffold(
        backgroundColor: AppColors.paleBlue,
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: const [
              SizedBox(height: 8),
              _PackagesHeader(),
              SizedBox(height: 16),
              _PackageList(),
              SizedBox(height: 16),
              _EmptyStateExample(),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Mock data (UI-only, clearly identified as sample content)
// ---------------------------------------------------------------------------

class IncludedProductMock {
  const IncludedProductMock({required this.name, required this.quantity});
  final String name;
  final String quantity;
}

class PackageMock {
  const PackageMock({
    required this.id,
    required this.name,
    required this.description,
    required this.originalPrice,
    required this.promotionalPrice,
    required this.discountLabel,
    required this.available,
    required this.includedProducts,
  });
  final String id;
  final String name;
  final String description;
  final String originalPrice;
  final String promotionalPrice;
  final String discountLabel;
  final bool available;
  final List<IncludedProductMock> includedProducts;
}

const _packages = <PackageMock>[
  PackageMock(
    id: 'pkg-owambe-pack',
    name: 'Owambe Pack',
    description: 'Beef + Chicken + Turkey + Fish + More',
    originalPrice: '₦170,000',
    promotionalPrice: '₦145,000',
    discountLabel: 'SAVE ₦25,000',
    available: true,
    includedProducts: [
      IncludedProductMock(name: 'Frozen Beef', quantity: '2kg'),
      IncludedProductMock(name: 'Frozen Chicken', quantity: '2kg'),
      IncludedProductMock(name: 'Turkey Wings', quantity: '1kg'),
      IncludedProductMock(name: 'Frozen Fish', quantity: '1kg'),
      IncludedProductMock(name: 'Mixed Vegetables', quantity: '1 pack'),
    ],
  ),
  PackageMock(
    id: 'pkg-family-feast',
    name: 'Family Feast Bundle',
    description: 'Promotional bundle (mock)',
    originalPrice: '₦100,000',
    promotionalPrice: '₦85,000',
    discountLabel: 'SAVE ₦15,000',
    available: true,
    includedProducts: [
      IncludedProductMock(name: 'Frozen Beef', quantity: '1kg'),
      IncludedProductMock(name: 'Frozen Chicken', quantity: '1kg'),
      IncludedProductMock(name: 'Frozen Shrimp', quantity: '500g'),
      IncludedProductMock(name: 'Mixed Vegetables', quantity: '2 packs'),
    ],
  ),
  PackageMock(
    id: 'pkg-weekend-snack-pack',
    name: 'Weekend Snack Pack',
    description: 'Promotional bundle (mock)',
    originalPrice: '₦55,000',
    promotionalPrice: '₦45,000',
    discountLabel: 'SAVE ₦10,000',
    available: true,
    includedProducts: [
      IncludedProductMock(name: 'Frozen Fish', quantity: '1kg'),
      IncludedProductMock(name: 'Chicken Laps', quantity: '1kg'),
      IncludedProductMock(name: 'Mixed Vegetables', quantity: '1 pack'),
    ],
  ),
];

// ---------------------------------------------------------------------------
// Header
// ---------------------------------------------------------------------------

class _PackagesHeader extends StatelessWidget {
  const _PackagesHeader();

  @override
  Widget build(BuildContext context) {
    return Text('Promotional Packages', style: AppTypography.mainTitle);
  }
}

// ---------------------------------------------------------------------------
// Package listing
// ---------------------------------------------------------------------------

class _PackageList extends StatelessWidget {
  const _PackageList();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Available Packages',
          trailing: Text(
            '${_packages.length} packages',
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
          itemCount: _packages.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _PackageCard(package: _packages[index]),
            );
          },
        ),
      ],
    );
  }
}

class _PackageCard extends StatelessWidget {
  const _PackageCard({required this.package});

  final PackageMock package;

  @override
  Widget build(BuildContext context) {
    final expansionViewModel = context.watch<PackageExpansionViewModel>();
    final isExpanded = expansionViewModel.isExpanded(package.id);

    return AppCard(
      padding: EdgeInsets.zero,
      onTap: () {
        context.push('/package/${package.id}');
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Package image
          Stack(
            children: [
              AppImageContainer(
                width: double.infinity,
                height: 160,
                borderRadius: 12,
                placeholderIcon: Icons.local_shipping,
              ),
              if (!package.available)
                Positioned.fill(
                  child: Container(
                    color: AppColors.primaryText.withValues(alpha: 0.45),
                    child: const Center(
                      child: Icon(
                        Icons.remove_circle_outline,
                        color: AppColors.white,
                        size: 32,
                      ),
                    ),
                  ),
                ),
              Positioned(
                top: 8,
                right: 8,
                child: AppBadge(
                  label: package.discountLabel,
                  variant: AppBadgeVariant.info,
                ),
              ),
            ],
          ),
          // Package information
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  package.name,
                  style: AppTypography.productName.copyWith(fontSize: 16),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  package.description,
                  style: AppTypography.supporting.copyWith(fontSize: 11),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                // Included products summary
                Text(
                  'Includes: ${package.includedProducts.map((p) => '${p.name} ${p.quantity}').join(', ')}',
                  style: AppTypography.supporting.copyWith(
                    fontSize: 10,
                    color: AppColors.secondaryText,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                _IncludedProductsToggle(
                  packageId: package.id,
                  isExpanded: isExpanded,
                  onTap: () => expansionViewModel.toggleExpansion(package.id),
                ),
                if (isExpanded) ...[
                  const SizedBox(height: 8),
                  _ExpandedIncludedProducts(
                    packageId: package.id,
                    includedProducts: package.includedProducts,
                  ),
                ],
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          package.promotionalPrice,
                          style: AppTypography.productPrice.copyWith(
                            fontSize: 18,
                            color: AppColors.primaryBlue,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          package.originalPrice,
                          style: AppTypography.supporting.copyWith(
                            fontSize: 11,
                            decoration: TextDecoration.lineThrough,
                            color: AppColors.secondaryText,
                          ),
                        ),
                      ],
                    ),
                    if (!package.available)
                      AppBadge(
                        label: 'Unavailable',
                        variant: AppBadgeVariant.error,
                      )
                    else
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryBlue,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.chevron_right,
                              color: AppColors.white,
                              size: 16,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'View',
                              style: TextStyle(
                                fontFamily: AppTypography.fontFamily,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppColors.white,
                              ),
                            ),
                          ],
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

class _IncludedProductsToggle extends StatelessWidget {
  const _IncludedProductsToggle({
    required this.packageId,
    required this.isExpanded,
    required this.onTap,
  });

  final String packageId;
  final bool isExpanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final label = isExpanded
        ? 'Hide included products'
        : 'Show included products';
    return Semantics(
      button: true,
      expanded: isExpanded,
      label: label,
      child: InkWell(
        key: ValueKey<String>('included_products_toggle_$packageId'),
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: AppTypography.supporting.copyWith(
                fontSize: 11,
                color: AppColors.primaryBlue,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              isExpanded ? Icons.expand_less : Icons.expand_more,
              color: AppColors.primaryBlue,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}

class _ExpandedIncludedProducts extends StatelessWidget {
  const _ExpandedIncludedProducts({
    required this.packageId,
    required this.includedProducts,
  });

  final String packageId;
  final List<IncludedProductMock> includedProducts;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: ValueKey<String>('expanded_included_products_$packageId'),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.iceBlue,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          for (final product in includedProducts)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      product.name,
                      style: AppTypography.supporting.copyWith(
                        fontSize: 11,
                        color: AppColors.navy,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      product.quantity,
                      style: AppTypography.supporting.copyWith(
                        fontSize: 11,
                        color: AppColors.primaryBlue,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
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
// Empty state example
// ---------------------------------------------------------------------------

class _EmptyStateExample extends StatelessWidget {
  const _EmptyStateExample();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          const Icon(
            Icons.inventory_outlined,
            color: AppColors.secondaryText,
            size: 20,
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'No packages available',
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryText,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Check back later for new promotional packages.',
                style: AppTypography.supporting.copyWith(fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ===========================================================================
// Promotional Package Details Screen
// ===========================================================================

/// Promotional package details screen for the Fresh Freeze customer
/// application.
///
/// This is a visual, UI-only screen. All content uses clearly identified
/// mock data. No real API integration, business behaviour, package
/// eligibility, pricing calculations, cart operations or backend
/// communication is introduced in Unit 001.
class PromotionalPackageDetailsScreen extends StatelessWidget {
  const PromotionalPackageDetailsScreen({super.key, required this.packageId});

  final String packageId;

  @override
  Widget build(BuildContext context) {
    PackageMock? package;
    for (final candidate in _packages) {
      if (candidate.id == packageId) {
        package = candidate;
        break;
      }
    }

    if (package == null) {
      return const RouteNotFoundScreen();
    }

    return Scaffold(
      backgroundColor: AppColors.paleBlue,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            const SizedBox(height: 8),
            _PackageDetailsHeader(onBack: () => Navigator.of(context).pop()),
            const SizedBox(height: 16),
            _PackageDetailsImage(),
            const SizedBox(height: 16),
            _PackageDetailsInfo(package: package),
            const SizedBox(height: 16),
            _IncludedProductsSection(package: package),
            const SizedBox(height: 16),
            _PackagePricingSection(package: package),
            const SizedBox(height: 16),
            _PackageSelectionControl(packageId: package.id),
            const SizedBox(height: 16),
            _UnavailableStateExample(),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Details header with back button
// ---------------------------------------------------------------------------

class _PackageDetailsHeader extends StatelessWidget {
  const _PackageDetailsHeader({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: onBack,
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
          child: Text('Package Details', style: AppTypography.sectionTitle),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Details image
// ---------------------------------------------------------------------------

class _PackageDetailsImage extends StatelessWidget {
  const _PackageDetailsImage();

  @override
  Widget build(BuildContext context) {
    return AppImageContainer(
      width: double.infinity,
      height: 200,
      borderRadius: 14,
      placeholderIcon: Icons.local_shipping,
    );
  }
}

// ---------------------------------------------------------------------------
// Details info: name, description, availability
// ---------------------------------------------------------------------------

class _PackageDetailsInfo extends StatelessWidget {
  const _PackageDetailsInfo({required this.package});

  final PackageMock package;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
                      'PROMOTIONAL PACKAGE',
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
              if (!package.available)
                AppBadge(label: 'Unavailable', variant: AppBadgeVariant.error)
              else
                AppBadge(label: 'Available', variant: AppBadgeVariant.success),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            package.name,
            style: const TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            package.description,
            style: const TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 11,
              fontWeight: FontWeight.w400,
              color: AppColors.secondaryText,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Included products section (scrollable for long lists)
// ---------------------------------------------------------------------------

class _IncludedProductsSection extends StatelessWidget {
  const _IncludedProductsSection({required this.package});

  final PackageMock package;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Included Products',
          trailing: Text(
            '${package.includedProducts.length} items',
            style: AppTypography.supporting.copyWith(
              color: AppColors.primaryBlue,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 8),
        AppCard(
          padding: EdgeInsets.zero,
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: package.includedProducts.length,
            separatorBuilder: (context, index) =>
                const Divider(height: 1, color: AppColors.border),
            itemBuilder: (context, index) {
              final product = package.includedProducts[index];
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppColors.iceBlue,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.restaurant,
                        color: AppColors.primaryBlue,
                        size: 16,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        product.name,
                        style: const TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.navy,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.iceBlue,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        product.quantity,
                        style: const TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryBlue,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Package pricing section
// ---------------------------------------------------------------------------

class _PackagePricingSection extends StatelessWidget {
  const _PackagePricingSection({required this.package});

  final PackageMock package;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Package Pricing',
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Original Price',
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.secondaryText,
                ),
              ),
              Text(
                package.originalPrice,
                style: const TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.secondaryText,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Promotional Price',
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.navy,
                ),
              ),
              Text(
                package.promotionalPrice,
                style: const TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primaryBlue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Discount',
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.secondaryText,
                ),
              ),
              AppBadge(
                label: package.discountLabel,
                variant: AppBadgeVariant.info,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Temporary package selection control (no cart or purchase action)
// ---------------------------------------------------------------------------

class _PackageSelectionControl extends StatelessWidget {
  const _PackageSelectionControl({required this.packageId});

  final String packageId;

  @override
  Widget build(BuildContext context) {
    final selectionViewModel = context.watch<PackageSelectionViewModel>();
    final isSelected = selectionViewModel.isSelected(packageId);
    final label = isSelected ? 'Selected' : 'Select Package';

    return Semantics(
      button: true,
      selected: isSelected,
      label: label,
      child: GestureDetector(
        onTap: () => selectionViewModel.toggleSelection(packageId),
        child: AppCard(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Container(
            key: const Key('package_selection_control'),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.iceBlue : AppColors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? AppColors.primaryBlue : AppColors.border,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  isSelected
                      ? Icons.check_circle
                      : Icons.radio_button_unchecked,
                  color: isSelected
                      ? AppColors.primaryBlue
                      : AppColors.secondaryText,
                  size: 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    label,
                    style: AppTypography.supporting.copyWith(
                      fontSize: 13,
                      color: isSelected
                          ? AppColors.navy
                          : AppColors.primaryText,
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Unavailable state example
// ---------------------------------------------------------------------------

class _UnavailableStateExample extends StatelessWidget {
  const _UnavailableStateExample();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          const Icon(
            Icons.info_outline,
            color: AppColors.secondaryText,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Unavailable state',
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryText,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'This package is currently unavailable for purchase.',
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
