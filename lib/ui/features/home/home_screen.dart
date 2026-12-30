import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_image_container.dart';
import '../../core/widgets/section_header.dart';
import 'view_models/home_browsing_view_model.dart';

/// Home screen for the Fresh Freeze customer application.
///
/// This is a visual, UI-only screen inspired by the approved home screen
/// visual reference (docs/visual_representation/FIRST_SCREEN.md). All
/// content uses clearly identified mock data. No real API integration or
/// business behaviour is introduced in Unit 001.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeBrowsingViewModel>();
    return Scaffold(
      backgroundColor: AppColors.paleBlue,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                const _HomeHeader(),
                const SizedBox(height: 16),
                const _SearchAndFilter(),
                const SizedBox(height: 16),
                const _HeroBanner(),
                const SizedBox(height: 16),
                SectionHeader(
                  title: 'Shop by Category',
                  trailing: Text(
                    'See All',
                    style: AppTypography.supporting.copyWith(
                      color: AppColors.primaryBlue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                _CategoryRow(
                  selectedCategory: vm.selectedCategory,
                  onCategorySelected: vm.selectCategory,
                ),
                const SizedBox(height: 16),
                SectionHeader(
                  title: 'Popular Near You',
                  trailing: Text(
                    'See All',
                    style: AppTypography.supporting.copyWith(
                      color: AppColors.primaryBlue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const _ProductGrid(),
                const SizedBox(height: 16),
                SectionHeader(
                  title: 'Recommended for You',
                  trailing: Text(
                    'See All',
                    style: AppTypography.supporting.copyWith(
                      color: AppColors.primaryBlue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const _RecommendedRow(),
                const SizedBox(height: 16),
                SectionHeader(
                  title: 'Package Promotions',
                  trailing: Text(
                    'See All',
                    style: AppTypography.supporting.copyWith(
                      color: AppColors.primaryBlue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const _PackageRow(),
                const SizedBox(height: 16),
                const _AssuranceStrip(),
                const SizedBox(height: 16),
                const _StateExamples(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Mock data (UI-only, clearly identified as sample content)
// ---------------------------------------------------------------------------

class _CategoryMock {
  const _CategoryMock({required this.name, required this.selected});
  final String name;
  final bool selected;
}

class _ProductMock {
  const _ProductMock({
    required this.name,
    required this.detail,
    required this.price,
  });
  final String name;
  final String detail;
  final String price;
}

class _PackageMock {
  const _PackageMock({required this.name, required this.detail});
  final String name;
  final String detail;
}

const _categories = <_CategoryMock>[
  _CategoryMock(name: 'Beef', selected: true),
  _CategoryMock(name: 'Chicken', selected: false),
  _CategoryMock(name: 'Turkey', selected: false),
  _CategoryMock(name: 'Fish', selected: false),
  _CategoryMock(name: 'Packs', selected: false),
];

const _featured = <_ProductMock>[
  _ProductMock(
    name: 'Frozen Beef',
    detail: 'Premium Cut • 1kg Pack',
    price: '₦8,500/kg',
  ),
  _ProductMock(
    name: 'Chicken Laps',
    detail: 'Whole • Frozen • 1kg',
    price: '₦4,800/kg',
  ),
  _ProductMock(
    name: 'Turkey Wings',
    detail: 'Frozen • 1kg Pack',
    price: '₦5,200/kg',
  ),
  _ProductMock(
    name: 'Frozen Fish',
    detail: 'Mackerel • Whole • 1kg',
    price: '₦6,500/kg',
  ),
];

const _recommended = <_ProductMock>[
  _ProductMock(
    name: 'Frozen Shrimp',
    detail: 'Peeled • 500g',
    price: '₦9,800',
  ),
  _ProductMock(
    name: 'Mixed Vegetables',
    detail: '500g Pack',
    price: '₦2,500',
  ),
];

const _packages = <_PackageMock>[
  _PackageMock(
    name: 'Family Feast Bundle',
    detail: 'Promotional bundle (mock)',
  ),
  _PackageMock(
    name: 'Weekend Snack Pack',
    detail: 'Promotional bundle (mock)',
  ),
];

// ---------------------------------------------------------------------------
// Hero gradient colours
// ---------------------------------------------------------------------------

const _heroGradient = <Color>[
  Color(0xFF082B70),
  Color(0xFF087DE0),
];

// ---------------------------------------------------------------------------
// Segment 01 — Header: brand identity, delivery location, profile
// ---------------------------------------------------------------------------

class _HomeHeader extends StatelessWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Brand identity
        Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primaryBlue,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.ac_unit,
                color: AppColors.white,
                size: 24,
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Fresh Freeze',
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navy,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'FROZEN FOODS • IBADAN',
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondaryText,
                    letterSpacing: 0.6,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Delivery location and profile
        Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  const Icon(
                    Icons.location_pin,
                    color: AppColors.primaryBlue,
                    size: 20,
                  ),
                  const SizedBox(width: 6),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Deliver to',
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                          color: AppColors.secondaryText,
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'Ibadan, Oyo',
                            style: TextStyle(
                              fontFamily: AppTypography.fontFamily,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.navy,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.keyboard_arrow_down,
                            color: AppColors.deepBlue,
                            size: 12,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 39,
                  height: 39,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.border),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.secondaryText.withValues(alpha: 0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(
                        Icons.person_outline,
                        color: AppColors.navy,
                        size: 20,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 7),
                Container(
                  width: 39,
                  height: 39,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.border),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.secondaryText.withValues(alpha: 0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(
                        Icons.notifications_none,
                        color: AppColors.navy,
                        size: 20,
                      ),
                      Positioned(
                        right: 7,
                        top: 7,
                        child: _NotificationDot(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Segment 02 — Search bar and filter control
// ---------------------------------------------------------------------------

class _SearchAndFilter extends StatelessWidget {
  const _SearchAndFilter();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.iceBlue,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const SizedBox(width: 14),
                const Icon(
                  Icons.search,
                  color: AppColors.primaryBlue,
                  size: 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Search beef, chicken, fish...',
                    style: AppTypography.supporting.copyWith(
                      fontSize: 12,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 7),
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.primaryBlue,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.tune,
            color: AppColors.white,
            size: 20,
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Segment 03 — Promotional hero banner
// ---------------------------------------------------------------------------

class _HeroBanner extends StatelessWidget {
  const _HeroBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 161,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: _heroGradient,
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.secondaryText.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Promotional text (left)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'FROZEN PARTY ESSENTIALS',
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Owambe Pack',
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: AppColors.white,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 3),
                const Text(
                  '₦145,000',
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFFFFE15A),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Beef + Chicken + Turkey + Fish + More',
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 8,
                    fontWeight: FontWeight.w400,
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  width: 100,
                  height: 29,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Shop Now',
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          color: AppColors.navy,
                        ),
                      ),
                      SizedBox(width: 3),
                      Icon(
                        Icons.arrow_right,
                        color: AppColors.navy,
                        size: 10,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Food photography placeholder (right)
          Positioned(
            right: 0,
            bottom: 0,
            child: AppImageContainer(
              width: 150,
              height: 161,
              borderRadius: 16,
              placeholderIcon: Icons.restaurant,
            ),
          ),
          // Savings badge (upper right)
          Positioned(
            right: 12,
            top: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(8),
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
                  const Icon(
                    Icons.ac_unit,
                    color: AppColors.primaryBlue,
                    size: 12,
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    'SAVE',
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 8,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryBlue,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    '₦25,000',
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: AppColors.navy,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Segment 04 — Shop by Category (horizontal row of 5 cards)
// ---------------------------------------------------------------------------

class _CategoryRow extends StatelessWidget {
  const _CategoryRow({
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final String selectedCategory;
  final void Function(String name) onCategorySelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 68,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: _CategoryCard(
              category: category,
              selected: selectedCategory == category.name,
              onTap: () => onCategorySelected(category.name),
            ),
          );
        },
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.category,
    required this.selected,
    required this.onTap,
  });

  final _CategoryMock category;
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
      default:
        return Icons.category;
    }
  }
}

// ---------------------------------------------------------------------------
// Segment 05 — Popular Near You (2x2 product grid)
// ---------------------------------------------------------------------------

class _ProductGrid extends StatelessWidget {
  const _ProductGrid();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Flexible(child: _ProductCard(product: _featured[0])),
            const SizedBox(width: 8),
            Flexible(child: _ProductCard(product: _featured[1])),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Flexible(child: _ProductCard(product: _featured[2])),
            const SizedBox(width: 8),
            Flexible(child: _ProductCard(product: _featured[3])),
          ],
        ),
      ],
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.product});

  final _ProductMock product;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product photograph
          // Product photograph
          SizedBox(
            height: 160,
            child: Stack(
              children: [
                AppImageContainer(
                  width: double.infinity,
                  height: double.infinity,
                  borderRadius: 12,
                  placeholderIcon: Icons.restaurant,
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
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'Best Seller',
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 8,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryBlue,
                      ),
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
                  style: AppTypography.productName.copyWith(fontSize: 12),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  product.detail,
                  style: AppTypography.supporting.copyWith(fontSize: 9),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        product.price,
                        style: AppTypography.productPrice.copyWith(
                          fontSize: 13,
                          color: AppColors.primaryBlue,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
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
// Segment 05b — Recommended products (display-only, no add action)
// ---------------------------------------------------------------------------

class _RecommendedRow extends StatelessWidget {
  const _RecommendedRow();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _recommended.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: _RecommendedCard(product: _recommended[index]),
          );
        },
      ),
    );
  }
}

class _RecommendedCard extends StatelessWidget {
  const _RecommendedCard({required this.product});

  final _ProductMock product;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: AppImageContainer(
              width: double.infinity,
              height: double.infinity,
              borderRadius: 12,
              placeholderIcon: Icons.restaurant,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: AppTypography.productName.copyWith(fontSize: 12),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  product.detail,
                  style: AppTypography.supporting.copyWith(fontSize: 9),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  product.price,
                  style: AppTypography.productPrice.copyWith(
                    fontSize: 13,
                    color: AppColors.primaryBlue,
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
// Segment 06 — Package promotions
// ---------------------------------------------------------------------------

class _PackageRow extends StatelessWidget {
  const _PackageRow();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _packages.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: _PackageCard(package: _packages[index]),
          );
        },
      ),
    );
  }
}

class _PackageCard extends StatelessWidget {
  const _PackageCard({required this.package});

  final _PackageMock package;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          AppImageContainer(
            width: 64,
            height: 64,
            borderRadius: 10,
            placeholderIcon: Icons.local_shipping,
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                package.name,
                style: AppTypography.productName.copyWith(fontSize: 13),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                package.detail,
                style: AppTypography.supporting.copyWith(fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Segment 07 — Service assurance strip
// ---------------------------------------------------------------------------

class _AssuranceStrip extends StatelessWidget {
  const _AssuranceStrip();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 31,
      decoration: BoxDecoration(
        color: AppColors.iceBlue,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          _AssuranceItem(
            icon: Icons.ac_unit,
            title: 'Frozen',
            subtitle: 'Guaranteed',
          ),
          _AssuranceDivider(),
          _AssuranceItem(
            icon: Icons.local_shipping,
            title: 'Fast Delivery',
            subtitle: 'In Ibadan',
          ),
          _AssuranceDivider(),
          _AssuranceItem(
            icon: Icons.shield,
            title: 'Quality',
            subtitle: 'Assured',
          ),
        ],
      ),
    );
  }
}

class _AssuranceItem extends StatelessWidget {
  const _AssuranceItem({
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
          const SizedBox(width: 8),
          Icon(icon, color: AppColors.primaryBlue, size: 17),
          const SizedBox(width: 6),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 8,
                  fontWeight: FontWeight.w700,
                  color: AppColors.navy,
                ),
              ),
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
    return Container(
      width: 1,
      height: 16,
      color: AppColors.border,
    );
  }
}

// ---------------------------------------------------------------------------
// Notification dot (small red indicator on notification bell)
// ---------------------------------------------------------------------------

class _NotificationDot extends StatelessWidget {
  const _NotificationDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: AppColors.errorRed,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.white, width: 1.5),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Segment 08 — Loading and empty visual examples (alternative states)
// ---------------------------------------------------------------------------

class _StateExamples extends StatefulWidget {
  const _StateExamples();

  @override
  State<_StateExamples> createState() => _StateExamplesState();
}

class _StateExamplesState extends State<_StateExamples> {
  String _activeState = 'populated';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: 'State Examples'),
        const SizedBox(height: 8),
        ToggleButtons(
          isSelected: <bool>[
            _activeState == 'loading',
            _activeState == 'empty',
            _activeState == 'populated',
          ],
          onPressed: (int index) {
            setState(() {
              _activeState = ['loading', 'empty', 'populated'][index];
            });
          },
          borderRadius: BorderRadius.circular(8),
          selectedBorderColor: AppColors.primaryBlue,
          borderColor: AppColors.border,
          color: AppColors.secondaryText,
          fillColor: AppColors.primaryBlue.withValues(alpha: 0.1),
          selectedColor: AppColors.primaryBlue,
          constraints: const BoxConstraints(
            minWidth: 80,
            minHeight: 36,
          ),
          children: const <Widget>[
            SizedBox(width: 80, child: Text('Loading', textAlign: TextAlign.center)),
            SizedBox(width: 80, child: Text('Empty', textAlign: TextAlign.center)),
            SizedBox(width: 80, child: Text('Populated', textAlign: TextAlign.center)),
          ],
        ),
        const SizedBox(height: 12),
        if (_activeState == 'loading') ...[
          AppCard(
            child: Row(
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
                      'Loading state',
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryText,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Sample content is loading...',
                      style: AppTypography.supporting.copyWith(fontSize: 10),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ] else if (_activeState == 'empty') ...[
          AppCard(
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
                      'Empty state',
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryText,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'No products available in this category.',
                      style: AppTypography.supporting.copyWith(fontSize: 10),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ] else ...[
          AppCard(
            child: Row(
              children: [
                const Icon(
                  Icons.check_circle,
                  color: AppColors.successGreen,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Populated state',
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryText,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Sample content is displayed above.',
                      style: AppTypography.supporting.copyWith(fontSize: 10),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
