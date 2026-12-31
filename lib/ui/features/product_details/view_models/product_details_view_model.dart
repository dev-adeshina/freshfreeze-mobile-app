import 'package:flutter/foundation.dart';

import 'package:freshfreeze/data/models/product_option.dart';

/// ViewModel for the product-details screen.
///
/// Owns selected variation, selected pack size, and quantity state for the
/// currently displayed product. The view binds to this ViewModel through
/// Provider and remains responsible for presentation only. No real pricing,
/// inventory, cart, or backend interaction is performed here.
class ProductDetailsViewModel extends ChangeNotifier {
  ProductDetailsViewModel({
    List<ProductVariation> variations = const <ProductVariation>[],
    String? initialVariationId,
    String? initialPackSizeId,
  }) : _variations = List<ProductVariation>.unmodifiable(variations) {
    _selectedVariation = _resolveInitialVariation(
      _variations,
      initialVariationId,
    );
    _selectedPackSize = _resolveInitialPackSize(
      _selectedVariation,
      initialPackSizeId,
    );
  }

  final List<ProductVariation> _variations;
  ProductVariation? _selectedVariation;
  PackSize? _selectedPackSize;
  int _quantity = 1;

  /// Variations configured for the current product. Empty when none are
  /// configured.
  List<ProductVariation> get variations => _variations;

  ProductVariation? get selectedVariation => _selectedVariation;
  PackSize? get selectedPackSize => _selectedPackSize;

  /// Pack sizes belonging to the currently selected variation. Empty when no
  /// variation is selected or the selected variation has no pack sizes.
  List<PackSize> get availablePackSizes =>
      _selectedVariation?.packSizes ?? const <PackSize>[];

  int get quantity => _quantity;

  /// Whether the quantity can be decreased (above minimum of 1).
  bool get canDecrease => _quantity > 1;

  /// Whether the quantity can be increased. No artificial application-level
  /// maximum is introduced; an existing confirmed maximum would be enforced
  /// here if one were defined.
  bool get canIncrease => true;

  void selectVariation(String variationId) {
    final variation = _findVariation(variationId);
    if (variation == null || !variation.available) {
      return;
    }
    if (_selectedVariation?.id == variation.id) {
      return;
    }
    _selectedVariation = variation;
    // A pack size belongs to a specific variation; clear selection when the
    // variation changes. Do not invent a default pack size.
    _selectedPackSize = null;
    // Preserve quantity when changing to another valid variation.
    notifyListeners();
  }

  void selectPackSize(String packSizeId) {
    final variation = _selectedVariation;
    if (variation == null) {
      return;
    }
    final packSize = _findPackSize(variation, packSizeId);
    if (packSize == null || !packSize.available) {
      return;
    }
    if (_selectedPackSize?.id == packSize.id) {
      return;
    }
    _selectedPackSize = packSize;
    // Preserve quantity when changing to another valid pack size.
    notifyListeners();
  }

  void increaseQuantity() {
    _quantity++;
    notifyListeners();
  }

  void decreaseQuantity() {
    if (_quantity <= 1) {
      return;
    }
    _quantity--;
    notifyListeners();
  }

  ProductVariation? _findVariation(String variationId) {
    for (final variation in _variations) {
      if (variation.id == variationId) {
        return variation;
      }
    }
    return null;
  }

  static PackSize? _findPackSize(
    ProductVariation variation,
    String packSizeId,
  ) {
    for (final packSize in variation.packSizes) {
      if (packSize.id == packSizeId) {
        return packSize;
      }
    }
    return null;
  }

  static ProductVariation? _resolveInitialVariation(
    List<ProductVariation> variations,
    String? initialVariationId,
  ) {
    if (initialVariationId == null) {
      return null;
    }
    for (final variation in variations) {
      if (variation.id == initialVariationId && variation.available) {
        return variation;
      }
    }
    return null;
  }

  static PackSize? _resolveInitialPackSize(
    ProductVariation? variation,
    String? initialPackSizeId,
  ) {
    if (variation == null || initialPackSizeId == null) {
      return null;
    }
    for (final packSize in variation.packSizes) {
      if (packSize.id == initialPackSizeId && packSize.available) {
        return packSize;
      }
    }
    return null;
  }
}
