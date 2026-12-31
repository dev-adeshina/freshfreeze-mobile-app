import 'package:flutter_test/flutter_test.dart';

import 'package:freshfreeze/ui/features/packages/view_models/package_expansion_view_model.dart';
import 'package:freshfreeze/ui/features/packages/view_models/package_selection_view_model.dart';

// Existing stable package IDs from the local/mock 001.008 package data.
const _owambe = 'pkg-owambe-pack';
const _family = 'pkg-family-feast';
const _weekend = 'pkg-weekend-snack-pack';

void main() {
  group('PackageSelectionViewModel', () {
    test('all packages start unselected', () {
      final vm = PackageSelectionViewModel();

      expect(vm.selectedPackageIds, isEmpty);
      expect(vm.isSelected(_owambe), isFalse);
      expect(vm.isSelected(_family), isFalse);
      expect(vm.isSelected(_weekend), isFalse);
      vm.dispose();
    });

    test(
      'toggling selects an unselected package and deselects a selected one',
      () {
        final vm = PackageSelectionViewModel();

        vm.toggleSelection(_owambe);
        expect(vm.isSelected(_owambe), isTrue);
        expect(vm.selectedPackageIds, <String>{_owambe});

        vm.toggleSelection(_owambe);
        expect(vm.isSelected(_owambe), isFalse);
        expect(vm.selectedPackageIds, isEmpty);
        vm.dispose();
      },
    );

    test('different packages are selected independently', () {
      final vm = PackageSelectionViewModel();

      vm.toggleSelection(_owambe);
      vm.toggleSelection(_family);

      expect(vm.selectedPackageIds, <String>{_owambe, _family});
      expect(vm.isSelected(_weekend), isFalse);

      vm.toggleSelection(_owambe);
      expect(vm.isSelected(_owambe), isFalse);
      expect(vm.isSelected(_family), isTrue);
      expect(vm.isSelected(_weekend), isFalse);
      vm.dispose();
    });

    test(
      'selection state is keyed by stable package ID and not display name',
      () {
        final vm = PackageSelectionViewModel();

        vm.toggleSelection(_owambe);
        expect(vm.isSelected('Owambe Pack'), isFalse);
        expect(vm.selectedPackageIds.contains('Owambe Pack'), isFalse);
        vm.dispose();
      },
    );

    test('empty package ID does not change selection or notify listeners', () {
      final vm = PackageSelectionViewModel();
      var notifications = 0;
      vm.addListener(() => notifications++);

      vm.toggleSelection('');
      expect(vm.selectedPackageIds, isEmpty);
      expect(notifications, 0);
      vm.dispose();
    });

    test('selection is memory-only session state with no persistence', () {
      final firstSession = PackageSelectionViewModel()
        ..toggleSelection(_owambe)
        ..toggleSelection(_family);
      final newSession = PackageSelectionViewModel();

      expect(firstSession.selectedPackageIds, <String>{_owambe, _family});
      expect(newSession.selectedPackageIds, isEmpty);
      firstSession.dispose();
      newSession.dispose();
    });
  });

  group('PackageExpansionViewModel', () {
    test('all listing cards start collapsed', () {
      final vm = PackageExpansionViewModel();

      expect(vm.isExpanded(_owambe), isFalse);
      expect(vm.isExpanded(_family), isFalse);
      expect(vm.isExpanded(_weekend), isFalse);
      vm.dispose();
    });

    test('expansion and collapse are independent for each package ID', () {
      final vm = PackageExpansionViewModel();

      vm.toggleExpansion(_owambe);
      expect(vm.isExpanded(_owambe), isTrue);
      expect(vm.isExpanded(_family), isFalse);

      vm.toggleExpansion(_family);
      expect(vm.isExpanded(_owambe), isTrue);
      expect(vm.isExpanded(_family), isTrue);
      expect(vm.isExpanded(_weekend), isFalse);

      vm.toggleExpansion(_owambe);
      expect(vm.isExpanded(_owambe), isFalse);
      expect(vm.isExpanded(_family), isTrue);
      vm.dispose();
    });

    test('expansion state is separate from package-selection state', () {
      final expansion = PackageExpansionViewModel();
      final selection = PackageSelectionViewModel();

      expansion.toggleExpansion(_owambe);
      expect(selection.selectedPackageIds, isEmpty);

      selection.toggleSelection(_family);
      expect(expansion.isExpanded(_family), isFalse);
      expect(expansion.isExpanded(_owambe), isTrue);
      expansion.dispose();
      selection.dispose();
    });
  });
}
