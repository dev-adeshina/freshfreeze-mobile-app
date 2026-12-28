import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_image_container.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/section_header.dart';

/// Product catalogue screen for the Fresh Freeze customer application.
///
/// This is a visual, UI-only screen inspired by the approved visual
/// references (docs/visual_representation/). All content uses clearly
/// identified mock data. No real API integration or business behaviour
/// is introduced in Unit 001.
class CatalogueScreen extends StatelessWidget {
  const CatalogueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paleBlue,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            const SizedBox(height: 8),
            const _CatalogueHeader(),
            const SizedBox(height: 16),
            const _SearchField(),
            const SizedBox(height: 16),
            const _CategorySelection(),
            const SizedBox(height: 16),
            const _FilterAndSortControls(),
            const SizedBox(height: 16),
            const _ProductGrid(),
            const SizedBox(height: 16),
            const _LoadingStateExample(),
            const SizedBox(height: 16),
            const _EmptyStateExample(),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Mock data (UI-only, clearly identified as sample content)
// ---------------------------------------------------------------------------

class _CatalogueCategoryMock {
  const _CatalogueCategoryMock({required this.name, required this.selected});
  final String name;
  final bool selected;
}

class _CatalogueProductMock {
  const _CatalogueProductMock({
    required this.name,
    required this.detail,
    required this.price,
    required this.available,
  });
  final String name;
  final String detail;
  final String price;
  final bool available;
}

const _categories = <_CatalogueCategoryMock>[
  _CatalogueCategoryMock(name: 'Beef', selected: true),
  _CatalogueCategoryMock(name: 'Chicken', selected: false),
  _CatalogueCategoryMock(name: 'Turkey', selected: false),
  _CatalogueCategoryMock(name: 'Fish', selected: false),
  _CatalogueCategoryMock(name: 'Packs', selected: false),
  _CatalogueCategoryMock(name: 'Seafood', selected: false),
  _CatalogueCategoryMock(name: 'Dairy', selected: false),
];

const _products = <_CatalogueProductMock>[
  _CatalogueProductMock(
    name: 'Frozen Beef',
    detail: 'Premium Cut • 1kg Pack',
    price: '₦8,500/kg',
    available: true,
  ),
  _CatalogueProductMock(
    name: 'Chicken Laps',
    detail: 'Whole • Frozen • 1kg',
    price: '₦4,800/kg',
    available: true,
  ),
  _CatalogueProductMock(
    name: 'Turkey Wings',
    detail: 'Frozen • 1kg Pack',
    price: '₦5,200/kg',
    available: true,
  ),
  _CatalogueProductMock(
    name: 'Frozen Fish',
    detail: 'Mackerel • Whole • 1kg',
    price: '₦6,500/kg',
    available: true,
  ),
  _CatalogueProductMock(
    name: 'Frozen Shrimp',
    detail: 'Peeled • 500g',
    price: '₦9,800',
    available: false,
  ),
  _CatalogueProductMock(
    name: 'Mixed Vegetables',
    detail: '500g Pack',
    price: '₦2,500',
    available: true,
  ),
];

// ---------------------------------------------------------------------------
// Header: catalogue title
// ---------------------------------------------------------------------------

class _CatalogueHeader extends StatelessWidget {
  const _CatalogueHeader();

  @override
  Widget build(BuildContext context) {
    return Text(
      'Shop',
      style: AppTypography.mainTitle,
    );
  }
}

// ---------------------------------------------------------------------------
// Search field appearance
// ---------------------------------------------------------------------------

class _SearchField extends StatelessWidget {
  const _SearchField();

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      hint: 'Search beef, chicken, fish...',
      prefixIcon: Icons.search,
      suffixIcon: Icons.filter_list_outlined,
    );
  }
}

// ---------------------------------------------------------------------------
// Category selection presentation
// ---------------------------------------------------------------------------

class _CategorySelection extends StatelessWidget {
  const _CategorySelection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Category',
          trailing: Text(
            'See All',
            style: AppTypography.supporting.copyWith(
              color: AppColors.primaryBlue,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 72,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final category = _categories[index];
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: _CategoryChip(category: category),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.category});

  final _CatalogueCategoryMock category;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      decoration: BoxDecoration(
        color: category.selected
            ? AppColors.primaryBlue
            : AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: category.selected
            ? null
            : Border.all(color: AppColors.border),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            _categoryIcon(category.name),
            color: category.selected ? AppColors.white : AppColors.primaryBlue,
            size: 20,
          ),
          const SizedBox(height: 4),
          Text(
            category.name,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: category.selected
                  ? AppColors.white
                  : AppColors.primaryText,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  IconData _categoryIcon(String name) {
    switch (name) {
      case 'Beef':
        return Icons.food_bank;
      case 'Chicken':
        return Icons.food_bank;
      case 'Turkey':
        return Icons.food_bank;
      case 'Fish':
        return Icons.waves;
      case 'Packs':
        return Icons.local_shipping;
      case 'Seafood':
        return Icons.waves;
      case 'Dairy':
        return Icons.local_grocery_store;
      default:
        return Icons.category;
    }
  }
}

// ---------------------------------------------------------------------------
// Filter and sort controls as visual elements
// ---------------------------------------------------------------------------

class _FilterAndSortControls extends StatelessWidget {
  const _FilterAndSortControls();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: null,
            icon: const Icon(Icons.tune, size: 18),
            label: const Text(
              'Filter',
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryBlue,
              ),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primaryBlue,
              side: const BorderSide(color: AppColors.border),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: null,
            icon: const Icon(Icons.sort, size: 18),
            label: const Text(
              'Sort',
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryBlue,
              ),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primaryBlue,
              side: const BorderSide(color: AppColors.border),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Product grid (two-column)
// ---------------------------------------------------------------------------

class _ProductGrid extends StatelessWidget {
  const _ProductGrid();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'All Products',
          trailing: Text(
            '${_products.length} items',
            style: AppTypography.supporting.copyWith(
              color: AppColors.primaryBlue,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 8),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 0.78,
          ),
          itemCount: _products.length,
          itemBuilder: (context, index) {
            return _ProductCard(product: _products[index]);
          },
        ),
      ],
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.product});

  final _CatalogueProductMock product;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product photograph
          Expanded(
            child: Stack(
              children: [
                AppImageContainer(
                  width: double.infinity,
                  height: double.infinity,
                  borderRadius: 12,
                  placeholderIcon: Icons.restaurant,
                ),
                if (!product.available)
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
                  child: Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      color: AppColors.white.withValues(alpha: 0.9),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.favorite_border,
                      color: AppColors.secondaryText,
                      size: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Product information
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: AppTypography.productName.copyWith(fontSize: 14),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  product.detail,
                  style: AppTypography.supporting.copyWith(fontSize: 10),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      product.price,
                      style: AppTypography.productPrice.copyWith(
                        fontSize: 16,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                    if (!product.available)
                      AppBadge(
                        label: 'Unavailable',
                        variant: AppBadgeVariant.error,
                      )
                    else
                      Container(
                        width: 57,
                        height: 24,
                        decoration: BoxDecoration(
                          color: AppColors.primaryBlue,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.add,
                              color: AppColors.white,
                              size: 14,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Add',
                              style: TextStyle(
                                fontFamily: AppTypography.fontFamily,
                                fontSize: 10,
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

// ---------------------------------------------------------------------------
// Loading state example
// ---------------------------------------------------------------------------

class _LoadingStateExample extends StatelessWidget {
  const _LoadingStateExample();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Loading state',
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.primaryBlue,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Loading catalogue...',
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ),
            ],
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Empty state',
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
            ),
          ),
          const SizedBox(height: 8),
          Row(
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
                    'No products found',
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.secondaryText,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Try adjusting your filters or search term.',
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
