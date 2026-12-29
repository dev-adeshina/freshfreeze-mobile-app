import 'package:flutter_test/flutter_test.dart';

import 'package:freshfreeze/ui/features/catalogue/view_models/catalogue_browsing_view_model.dart';

void main() {
  group('CatalogueBrowsingViewModel', () {
    test('starts with default category, empty search, original sort', () {
      final vm = CatalogueBrowsingViewModel();
      expect(vm.selectedCategory, 'Beef');
      expect(vm.searchText, '');
      expect(vm.sortOption, CatalogueSortOption.original);
      vm.dispose();
    });

    test('selectCategory updates selected category', () {
      final vm = CatalogueBrowsingViewModel();
      vm.selectCategory('Chicken');
      expect(vm.selectedCategory, 'Chicken');
      vm.dispose();
    });

    test('selectCategory ignores duplicate selection', () {
      final vm = CatalogueBrowsingViewModel();
      vm.selectCategory('Beef');
      expect(vm.selectedCategory, 'Beef');
      vm.dispose();
    });

    test('onSearchChanged updates search text', () {
      final vm = CatalogueBrowsingViewModel();
      vm.onSearchChanged('Beef');
      expect(vm.searchText, 'Beef');
      vm.dispose();
    });

    test('setSortOption updates sort option', () {
      final vm = CatalogueBrowsingViewModel();
      vm.setSortOption(CatalogueSortOption.priceAscending);
      expect(vm.sortOption, CatalogueSortOption.priceAscending);
      vm.dispose();
    });

    test('clearSearch clears search text and controller', () {
      final vm = CatalogueBrowsingViewModel();
      vm.onSearchChanged('Fish');
      expect(vm.searchText, 'Fish');
      vm.clearSearch();
      expect(vm.searchText, '');
      expect(vm.searchController.text, '');
      vm.dispose();
    });

    test('filteredProducts returns all products when search is empty', () {
      final vm = CatalogueBrowsingViewModel();
      expect(vm.filteredProducts.length, 6);
      vm.dispose();
    });

    test('filteredProducts matches product name case-insensitively', () {
      final vm = CatalogueBrowsingViewModel();
      vm.onSearchChanged('beef');
      final names = vm.filteredProducts.map((p) => p.name).toList();
      expect(names, contains('Frozen Beef'));
      vm.dispose();
    });

    test('filteredProducts matches product detail', () {
      final vm = CatalogueBrowsingViewModel();
      vm.onSearchChanged('Whole');
      final names = vm.filteredProducts.map((p) => p.name).toList();
      expect(names, contains('Chicken Laps'));
      vm.dispose();
    });

    test('filteredProducts trims whitespace in query', () {
      final vm = CatalogueBrowsingViewModel();
      vm.onSearchChanged('  BEEF  ');
      final names = vm.filteredProducts.map((p) => p.name).toList();
      expect(names, contains('Frozen Beef'));
      vm.dispose();
    });

    test('filteredProducts returns empty when no match', () {
      final vm = CatalogueBrowsingViewModel();
      vm.onSearchChanged('nonexistent');
      expect(vm.filteredProducts, isEmpty);
      expect(vm.hasNoResults, isTrue);
      vm.dispose();
    });

    test('filteredProducts returns all when query empty', () {
      final vm = CatalogueBrowsingViewModel();
      vm.onSearchChanged('anything');
      expect(vm.filteredProducts, isEmpty);
      vm.onSearchChanged('');
      expect(vm.filteredProducts.length, 6);
      vm.dispose();
    });

    test('filteredProducts sorted by name A-Z', () {
      final vm = CatalogueBrowsingViewModel();
      vm.setSortOption(CatalogueSortOption.nameAscending);
      final names = vm.filteredProducts.map((p) => p.name).toList();
      for (int i = 1; i < names.length; i++) {
        expect(names[i - 1].compareTo(names[i]) <= 0, isTrue);
      }
      vm.dispose();
    });

    test('filteredProducts sorted by price low to high', () {
      final vm = CatalogueBrowsingViewModel();
      vm.setSortOption(CatalogueSortOption.priceAscending);
      final prices = vm.filteredProducts.map((p) => p.price).toList();
      expect(prices.first, '₦2,500');
      vm.dispose();
    });

    test('filteredProducts sorted by price high to low', () {
      final vm = CatalogueBrowsingViewModel();
      vm.setSortOption(CatalogueSortOption.priceDescending);
      final prices = vm.filteredProducts.map((p) => p.price).toList();
      expect(prices.first, '₦9,800');
      vm.dispose();
    });

    test('original sort preserves catalogue order', () {
      final vm = CatalogueBrowsingViewModel();
      final names = vm.filteredProducts.map((p) => p.name).toList();
      expect(names.first, 'Frozen Beef');
      vm.dispose();
    });

    test('hasProducts is true when catalogue has products', () {
      final vm = CatalogueBrowsingViewModel();
      expect(vm.hasProducts, isTrue);
      vm.dispose();
    });

    test('hasContent true when filtered results non-empty', () {
      final vm = CatalogueBrowsingViewModel();
      expect(vm.hasContent, isTrue);
      vm.dispose();
    });

    test('hasNoResults false when filtered results non-empty', () {
      final vm = CatalogueBrowsingViewModel();
      expect(vm.hasNoResults, isFalse);
      vm.dispose();
    });
  });
}
