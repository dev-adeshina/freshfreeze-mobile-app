import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/// ViewModel for the product-details screen.
///
/// Owns the selected product option (weight) and quantity state. The view
/// binds to this ViewModel through Provider and remains responsible for
/// presentation only. No real pricing, inventory, cart, or backend
/// interaction is performed here.
class ProductDetailsViewModel extends ChangeNotifier {
  static const List<String> weightOptions = <String>[
    '1kg',
    '2kg',
    '5kg',
    '10kg',
  ];

  String _selectedWeight = '1kg';
  int _quantity = 1;

  String get selectedWeight => _selectedWeight;
  int get quantity => _quantity;

  /// Whether the quantity can be decreased (above minimum of 1).
  bool get canDecrease => _quantity > 1;

  /// Whether the quantity can be increased. No artificial application-level
  /// maximum is introduced; an existing confirmed maximum would be enforced
  /// here if one were defined.
  bool get canIncrease => true;

  void selectWeight(String value) {
    if (!_isValidWeight(value) || _selectedWeight == value) {
      return;
    }
    _selectedWeight = value;
    // Preserve the current quantity when changing to another valid option.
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

  bool _isValidWeight(String value) => weightOptions.contains(value);

}
