import 'package:material_ui/material_ui.dart';

/// Sort options for the catalogue.
///
/// Only the options defined by the resolved 002.003 requirements are
/// available. Default sorting preserves the original catalogue order.
enum CatalogueSortOption {
  original,
  nameAscending,
  priceAscending,
  priceDescending,
}

/// ViewModel for the catalogue screen browsing state.
///
/// Owns the selected category, search input state, and sort selection for
/// the catalogue screen. The view binds to this ViewModel through Provider
/// and remains responsible for presentation only. No remote search,
/// server-side filtering/sorting, pagination, or API calls are performed.
///
/// Local search matching uses product names and details (case-insensitive
/// contains, trimmed query). Sorting uses the resolved sort options.
/// Filtering is not implemented because no filter options are defined in
/// the approved UI (see Q-002 blocker).
class CatalogueBrowsingViewModel extends ChangeNotifier {
  String _selectedCategory = 'Beef';
  String _searchText = '';
  CatalogueSortOption _sortOption = CatalogueSortOption.original;

  final TextEditingController searchController = TextEditingController();

  String get selectedCategory => _selectedCategory;
  String get searchText => _searchText;
  CatalogueSortOption get sortOption => _sortOption;

  void selectCategory(String name) {
    if (_selectedCategory == name) {
      return;
    }
    _selectedCategory = name;
    notifyListeners();
  }

  void onSearchChanged(String value) {
    if (_searchText == value) {
      return;
    }
    _searchText = value;
    notifyListeners();
  }

  void setSortOption(CatalogueSortOption option) {
    if (_sortOption == option) {
      return;
    }
    _sortOption = option;
    notifyListeners();
  }

  void clearSearch() {
    if (_searchText.isEmpty && searchController.text.isEmpty) {
      return;
    }
    _searchText = '';
    searchController.clear();
    notifyListeners();
  }

  /// The filtered and sorted products based on current search and sort state.
  ///
  /// Search matching uses product name and detail (case-insensitive contains,
  /// trimmed query). Sorting is applied to the matching results. The original
  /// catalogue data is not mutated.
  List<CatalogueProductMock> get filteredProducts {
    final query = _searchText.trim().toLowerCase();
    final results = _catalogueProducts.where((product) {
      if (query.isEmpty) {
        return true;
      }
      return product.name.toLowerCase().contains(query) ||
          product.detail.toLowerCase().contains(query);
    }).toList();

    switch (_sortOption) {
      case CatalogueSortOption.original:
        return results;
      case CatalogueSortOption.nameAscending:
        results.sort((a, b) => a.name.compareTo(b.name));
        return results;
      case CatalogueSortOption.priceAscending:
        results.sort((a, b) => _parsePrice(a.price).compareTo(_parsePrice(b.price)));
        return results;
      case CatalogueSortOption.priceDescending:
        results.sort((a, b) => _parsePrice(b.price).compareTo(_parsePrice(a.price)));
        return results;
    }
  }

  /// Whether the catalogue has any products at all.
  bool get hasProducts => _catalogueProducts.isNotEmpty;

  /// Whether the current search/filter selections produce zero results.
  bool get hasNoResults => hasProducts && filteredProducts.isEmpty;

  /// Whether content is available to display.
  bool get hasContent => filteredProducts.isNotEmpty;

  static double _parsePrice(String price) {
    final cleaned = price.replaceAll('₦', '').replaceAll('/kg', '').replaceAll(',', '').trim();
    return double.tryParse(cleaned) ?? 0.0;
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}

// Reference to the catalogue mock data (kept in sync with catalogue_screen.dart).
const List<CatalogueProductMock> _catalogueProducts = <CatalogueProductMock>[
  CatalogueProductMock(
    name: 'Frozen Beef',
    detail: 'Premium Cut • 1kg Pack',
    price: '₦8,500/kg',
    available: true,
  ),
  CatalogueProductMock(
    name: 'Chicken Laps',
    detail: 'Whole • Frozen • 1kg',
    price: '₦4,800/kg',
    available: true,
  ),
  CatalogueProductMock(
    name: 'Turkey Wings',
    detail: 'Frozen • 1kg Pack',
    price: '₦5,200/kg',
    available: true,
  ),
  CatalogueProductMock(
    name: 'Frozen Fish',
    detail: 'Mackerel • Whole • 1kg',
    price: '₦6,500/kg',
    available: true,
  ),
  CatalogueProductMock(
    name: 'Frozen Shrimp',
    detail: 'Peeled • 500g',
    price: '₦9,800',
    available: false,
  ),
  CatalogueProductMock(
    name: 'Mixed Vegetables',
    detail: '500g Pack',
    price: '₦2,500',
    available: true,
  ),
];

class CatalogueProductMock {
  const CatalogueProductMock({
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
