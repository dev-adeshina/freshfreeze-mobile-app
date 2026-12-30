import 'package:material_ui/material_ui.dart';

import 'package:freshfreeze/data/models/product.dart';
import 'package:freshfreeze/data/repositories/product_repository.dart';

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

/// The category that shows all products across all categories.
const String allCategories = 'All';

/// ViewModel for the catalogue screen browsing state.
///
/// Owns the selected category, search input state, sort selection, and
/// loading state for the catalogue screen. The view binds to this ViewModel
/// through Provider and remains responsible for presentation only. No remote
/// search, server-side filtering/sorting, pagination, or API calls are performed.
///
/// Local search matching uses product names, details, and category names
/// (case-insensitive contains, trimmed query). Sorting uses the resolved sort
/// options. Category filtering uses the product's category field.
/// Filtering by approved filter options is not implemented because no filter
/// options are defined in the approved UI (see Q-002 blocker).
class CatalogueBrowsingViewModel extends ChangeNotifier {
  String _selectedCategory = allCategories;
  String _searchText = '';
  CatalogueSortOption _sortOption = CatalogueSortOption.original;
  bool _isLoading = false;

  final TextEditingController searchController = TextEditingController();

  String get selectedCategory => _selectedCategory;
  String get searchText => _searchText;
  CatalogueSortOption get sortOption => _sortOption;
  bool get isLoading => _isLoading;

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

  void setLoading(bool loading) {
    if (_isLoading == loading) {
      return;
    }
    _isLoading = loading;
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

  /// The filtered and sorted products based on current category, search, and
  /// sort state.
  ///
  /// Category filtering uses the product's category field. When the selected
  /// category is [allCategories], all products are included. Search matching
  /// uses product name, detail, and category name (case-insensitive contains,
  /// trimmed query). Sorting is applied to the matching results. The original
  /// catalogue data is not mutated.
  List<Product> get filteredProducts {
    final query = _searchText.trim().toLowerCase();
    final results = _catalogueProducts.where((product) {
      if (_selectedCategory != allCategories && product.category != _selectedCategory) {
        return false;
      }
      if (query.isEmpty) {
        return true;
      }
      return product.name.toLowerCase().contains(query) ||
          product.detail.toLowerCase().contains(query) ||
          product.category.toLowerCase().contains(query);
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

  /// Whether the current category/search/filter selections produce zero results.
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
List<Product> get _catalogueProducts => ProductRepository.products;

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
