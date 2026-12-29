import 'package:flutter/foundation.dart';

/// ViewModel for the home screen browsing state.
///
/// Owns the selected category for the home screen's category entry points.
/// The view binds to this ViewModel through Provider and remains responsible
/// for presentation only. No real API integration, recommendation logic,
/// search, filtering or sorting is performed here.
class HomeBrowsingViewModel extends ChangeNotifier {
  String _selectedCategory = 'Beef';

  String get selectedCategory => _selectedCategory;

  void selectCategory(String name) {
    if (_selectedCategory == name) {
      return;
    }
    _selectedCategory = name;
    notifyListeners();
  }
}
