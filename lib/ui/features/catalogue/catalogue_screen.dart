import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_image_container.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/section_header.dart';
import 'view_models/catalogue_browsing_view_model.dart';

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
    final vm = context.watch<CatalogueBrowsingViewModel>();
    return Scaffold(
      backgroundColor: AppColors.paleBlue,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            const SizedBox(height: 8),
            const _CatalogueHeader(),
            const SizedBox(height: 16),
            _SearchField(vm: vm),
            const SizedBox(height: 16),
            _CategorySelection(
              selectedCategory: vm.selectedCategory,
              onCategorySelected: vm.selectCategory,
            ),
            const SizedBox(height: 16),
            _FilterAndSortControls(vm: vm),
            const SizedBox(height: 16),
            if (!vm.hasProducts)
              const _EmptyCatalogueStateExample()
            else if (vm.hasNoResults)
              const _NoResultsStateExample()
            else
              _ProductGrid(
                products: vm.filteredProducts,
                itemCount: vm.filteredProducts.length,
              ),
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

const _categories = <_CatalogueCategoryMock>[
  _CatalogueCategoryMock(name: 'Beef', selected: true),
  _CatalogueCategoryMock(name: 'Chicken', selected: false),
  _CatalogueCategoryMock(name: 'Turkey', selected: false),
  _CatalogueCategoryMock(name: 'Fish', selected: false),
  _CatalogueCategoryMock(name: 'Packs', selected: false),
  _CatalogueCategoryMock(name: 'Seafood', selected: false),
  _CatalogueCategoryMock(name: 'Dairy', selected: false),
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
  const _SearchField({required this.vm});

  final CatalogueBrowsingViewModel vm;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      controller: vm.searchController,
      hint: 'Search beef, chicken, fish...',
      prefixIcon: Icons.search,
      suffixIcon: Icons.filter_list_outlined,
      onChanged: vm.onSearchChanged,
    );
  }
}

// ---------------------------------------------------------------------------
// Category selection presentation
// ---------------------------------------------------------------------------

class _CategorySelection extends StatelessWidget {
  const _CategorySelection({
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final String selectedCategory;
  final void Function(String name) onCategorySelected;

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
                child: _CategoryChip(
                  category: category,
                  selected: selectedCategory == category.name,
                  onTap: () => onCategorySelected(category.name),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.category,
    required this.selected,
    required this.onTap,
  });

  final _CatalogueCategoryMock category;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 72,
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryBlue : AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: selected ? null : Border.all(color: AppColors.border),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _categoryIcon(category.name),
              color: selected ? AppColors.white : AppColors.primaryBlue,
              size: 20,
            ),
            const SizedBox(height: 4),
            Text(
              category.name,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: selected ? AppColors.white : AppColors.primaryText,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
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
  const _FilterAndSortControls({required this.vm});

  final CatalogueBrowsingViewModel vm;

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
            onPressed: () => _showSortBottomSheet(context),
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

  void _showSortBottomSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: CatalogueSortOption.values.map((option) {
            return ListTile(
              title: Text(
                _sortOptionLabel(option),
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.primaryText,
                ),
              ),
              trailing: vm.sortOption == option
                  ? const Icon(
                      Icons.check,
                      color: AppColors.primaryBlue,
                    )
                  : null,
              onTap: () {
                vm.setSortOption(option);
                Navigator.of(context).pop();
              },
            );
          }).toList(),
        );
      },
    );
  }

  String _sortOptionLabel(CatalogueSortOption option) {
    switch (option) {
      case CatalogueSortOption.original:
        return 'Original order';
      case CatalogueSortOption.nameAscending:
        return 'Name: A–Z';
      case CatalogueSortOption.priceAscending:
        return 'Price: Low to high';
      case CatalogueSortOption.priceDescending:
        return 'Price: High to low';
    }
  }
}

// ---------------------------------------------------------------------------
// Product grid (two-column)
// ---------------------------------------------------------------------------

class _ProductGrid extends StatelessWidget {
  const _ProductGrid({
    required this.products,
    required this.itemCount,
  });

  final List<CatalogueProductMock> products;
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'All Products',
          trailing: Text(
            '$itemCount items',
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
          itemCount: itemCount,
          itemBuilder: (context, index) {
            return _ProductCard(product: products[index]);
          },
        ),
      ],
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.product});

  final CatalogueProductMock product;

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

// ---------------------------------------------------------------------------
// Runtime empty catalogue state (no products in data)
// ---------------------------------------------------------------------------

class _EmptyCatalogueStateExample extends StatelessWidget {
  const _EmptyCatalogueStateExample();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Empty catalogue',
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
                    'No products available.',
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
// Runtime no-results state (search/filter produced zero matches)
// ---------------------------------------------------------------------------

class _NoResultsStateExample extends StatelessWidget {
  const _NoResultsStateExample();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'No results found',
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
                Icons.search_off,
                color: AppColors.secondaryText,
                size: 20,
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Try adjusting your filters or search term.',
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
