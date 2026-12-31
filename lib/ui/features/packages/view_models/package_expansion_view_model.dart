import 'package:flutter/foundation.dart';

/// Screen-local expansion state for included-product information on
/// promotional package listing cards.
///
/// Expansion is keyed by the existing stable [PackageMock.id] values, is
/// independent for each card, and is separate from package-selection state.
class PackageExpansionViewModel extends ChangeNotifier {
  final Set<String> _expandedPackageIds = <String>{};

  bool isExpanded(String packageId) => _expandedPackageIds.contains(packageId);

  /// Toggles expansion for [packageId] without affecting other cards.
  void toggleExpansion(String packageId) {
    if (packageId.isEmpty) {
      return;
    }
    if (!_expandedPackageIds.remove(packageId)) {
      _expandedPackageIds.add(packageId);
    }
    notifyListeners();
  }
}
