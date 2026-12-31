import 'package:flutter/foundation.dart';

/// Temporary, session-only selection state for promotional packages.
///
/// Selections are keyed by the existing stable [PackageMock.id] values and are
/// not persisted. This state is separate from cart state, pricing and
/// availability; selecting a package does not initiate a purchase.
class PackageSelectionViewModel extends ChangeNotifier {
  final Set<String> _selectedPackageIds = <String>{};

  /// Currently selected stable package IDs.
  Set<String> get selectedPackageIds =>
      Set<String>.unmodifiable(_selectedPackageIds);

  bool isSelected(String packageId) => _selectedPackageIds.contains(packageId);

  /// Toggles selection for [packageId] without affecting other packages.
  void toggleSelection(String packageId) {
    if (packageId.isEmpty) {
      return;
    }
    if (!_selectedPackageIds.remove(packageId)) {
      _selectedPackageIds.add(packageId);
    }
    notifyListeners();
  }
}
