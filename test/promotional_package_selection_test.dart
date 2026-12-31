import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'package:freshfreeze/core/config/app_router.dart';
import 'package:freshfreeze/core/theme/app_colors.dart';
import 'package:freshfreeze/core/theme/app_theme.dart';
import 'package:freshfreeze/ui/features/packages/promotional_packages_screen.dart';
import 'package:freshfreeze/ui/features/packages/view_models/package_selection_view_model.dart';

const _owambe = 'pkg-owambe-pack';
const _family = 'pkg-family-feast';
const _weekend = 'pkg-weekend-snack-pack';

Future<void> pumpRouter(WidgetTester tester, GoRouter router) async {
  await tester.pumpWidget(
    MaterialApp.router(theme: AppTheme.lightTheme, routerConfig: router),
  );
  await tester.pumpAndSettle();
}

Future<void> pumpListing(
  WidgetTester tester, {
  PackageSelectionViewModel? selectionViewModel,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.lightTheme,
      home: selectionViewModel == null
          ? const PromotionalPackagesScreen()
          : ChangeNotifierProvider<PackageSelectionViewModel>.value(
              value: selectionViewModel,
              child: const PromotionalPackagesScreen(),
            ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> tapListingToggle(WidgetTester tester, String packageId) async {
  final toggle = find.byKey(
    ValueKey<String>('included_products_toggle_$packageId'),
  );
  await tester.scrollUntilVisible(
    toggle,
    300,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.pumpAndSettle();
  await tester.tap(toggle);
  await tester.pumpAndSettle();
}

Future<void> showSelectionControl(WidgetTester tester) async {
  await tester.scrollUntilVisible(
    find.byKey(const Key('package_selection_control')),
    300,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.pumpAndSettle();
}

Future<void> showPackageName(WidgetTester tester, String name) async {
  await tester.scrollUntilVisible(
    find.text(name),
    -300,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.pumpAndSettle();
}

Future<void> tapSelectionControl(WidgetTester tester, String label) async {
  await showSelectionControl(tester);
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}

BoxDecoration selectionControlDecoration(WidgetTester tester) {
  return tester
          .widget<Container>(find.byKey(const Key('package_selection_control')))
          .decoration!
      as BoxDecoration;
}

PackageSelectionViewModel selectionViewModelFor(WidgetTester tester) {
  return Provider.of<PackageSelectionViewModel>(
    tester.element(find.byType(PromotionalPackageDetailsScreen)),
    listen: false,
  );
}

void main() {
  group('Package Details temporary selection', () {
    testWidgets('AC-001: package details start unselected', (tester) async {
      final router = createAppRouter();
      await pumpRouter(tester, router);
      router.go('/package/$_owambe');
      await tester.pumpAndSettle();

      expect(find.text('Package Details'), findsOneWidget);
      expect(find.text('Owambe Pack'), findsOneWidget);

      await showSelectionControl(tester);
      expect(find.text('Select Package'), findsOneWidget);
      expect(find.text('Selected'), findsNothing);
      expect(find.byIcon(Icons.radio_button_unchecked), findsOneWidget);
      expect(selectionControlDecoration(tester).color, AppColors.white);
      expect(
        selectionControlDecoration(tester).border,
        Border.all(color: AppColors.border),
      );
      expect(selectionViewModelFor(tester).selectedPackageIds, isEmpty);
      router.dispose();
    });

    testWidgets(
      'AC-002 and AC-003: selecting and deselecting shows visible feedback',
      (tester) async {
        final router = createAppRouter();
        await pumpRouter(tester, router);
        router.go('/package/$_owambe');
        await tester.pumpAndSettle();

        await tapSelectionControl(tester, 'Select Package');

        expect(find.text('Selected'), findsOneWidget);
        expect(find.text('Select Package'), findsNothing);
        expect(find.byIcon(Icons.check_circle), findsOneWidget);
        expect(selectionControlDecoration(tester).color, AppColors.iceBlue);
        expect(
          selectionControlDecoration(tester).border,
          Border.all(color: AppColors.primaryBlue),
        );
        expect(selectionViewModelFor(tester).isSelected(_owambe), isTrue);

        await tapSelectionControl(tester, 'Selected');

        expect(find.text('Select Package'), findsOneWidget);
        expect(find.text('Selected'), findsNothing);
        expect(find.byIcon(Icons.radio_button_unchecked), findsOneWidget);
        expect(selectionControlDecoration(tester).color, AppColors.white);
        expect(selectionViewModelFor(tester).isSelected(_owambe), isFalse);
        router.dispose();
      },
    );

    testWidgets(
      'AC-004 and AC-005: multiple selections survive navigation between package details in one session',
      (tester) async {
        final router = createAppRouter();
        await pumpRouter(tester, router);
        router.go('/package/$_owambe');
        await tester.pumpAndSettle();
        await showSelectionControl(tester);
        final firstSessionViewModel = selectionViewModelFor(tester);

        await tapSelectionControl(tester, 'Select Package');

        router.go('/package/$_family');
        await tester.pumpAndSettle();

        await showPackageName(tester, 'Family Feast Bundle');
        expect(find.text('Family Feast Bundle'), findsOneWidget);
        expect(selectionViewModelFor(tester), same(firstSessionViewModel));

        await showSelectionControl(tester);
        expect(find.text('Select Package'), findsOneWidget);
        await tapSelectionControl(tester, 'Select Package');
        expect(find.text('Selected'), findsOneWidget);

        router.go('/package/$_owambe');
        await tester.pumpAndSettle();
        await showSelectionControl(tester);
        expect(selectionViewModelFor(tester), same(firstSessionViewModel));
        expect(find.text('Selected'), findsOneWidget);
        expect(firstSessionViewModel.selectedPackageIds, <String>{
          _owambe,
          _family,
        });

        // Deselecting one package does not deselect the other.
        await tapSelectionControl(tester, 'Selected');
        expect(find.text('Select Package'), findsOneWidget);
        expect(firstSessionViewModel.isSelected(_owambe), isFalse);
        expect(firstSessionViewModel.isSelected(_family), isTrue);

        router.go('/package/$_family');
        await tester.pumpAndSettle();
        await showSelectionControl(tester);
        expect(find.text('Selected'), findsOneWidget);
        router.dispose();
      },
    );

    testWidgets('AC-006: a new application session starts unselected', (
      tester,
    ) async {
      final firstSession = createAppRouter();
      await pumpRouter(tester, firstSession);
      firstSession.go('/package/$_owambe');
      await tester.pumpAndSettle();
      await tapSelectionControl(tester, 'Select Package');
      expect(selectionViewModelFor(tester).isSelected(_owambe), isTrue);
      firstSession.dispose();

      final newSession = createAppRouter();
      await pumpRouter(tester, newSession);
      newSession.go('/package/$_owambe');
      await tester.pumpAndSettle();
      await showSelectionControl(tester);

      expect(find.text('Select Package'), findsOneWidget);
      expect(find.text('Selected'), findsNothing);
      expect(selectionViewModelFor(tester).selectedPackageIds, isEmpty);
      newSession.dispose();
    });

    testWidgets(
      'AC-012 to AC-015: selection preserves fixed contents and introduces no cart operations',
      (tester) async {
        final router = createAppRouter();
        await pumpRouter(tester, router);
        router.go('/package/$_owambe');
        await tester.pumpAndSettle();
        await showSelectionControl(tester);

        expect(find.text('₦145,000'), findsOneWidget);
        expect(find.text('₦170,000'), findsOneWidget);
        expect(find.text('SAVE ₦25,000'), findsWidgets);
        expect(find.text('Frozen Beef'), findsOneWidget);
        expect(find.text('2kg'), findsWidgets);

        await tapSelectionControl(tester, 'Select Package');

        expect(find.text('Included Products'), findsOneWidget);
        expect(find.text('Package Pricing'), findsOneWidget);
        expect(find.text('Add to Cart'), findsNothing);
        expect(find.text('Place Order'), findsNothing);
        expect(find.text('Checkout'), findsNothing);
        expect(find.byType(TextField), findsNothing);
        router.dispose();
      },
    );
  });

  group('Package selection session lifecycle', () {
    void noopListener() {}

    testWidgets(
      'disposing the owning router disposes its PackageSelectionViewModel and repeated disposal is safe',
      (tester) async {
        final router = createAppRouter();
        addTearDown(router.dispose);

        await pumpRouter(tester, router);
        router.go('/package/$_owambe');
        await tester.pumpAndSettle();
        await tapSelectionControl(tester, 'Select Package');

        final viewModel = selectionViewModelFor(tester);
        expect(viewModel.isSelected(_owambe), isTrue);
        expect(() {
          viewModel.addListener(noopListener);
          viewModel.removeListener(noopListener);
        }, returnsNormally);

        // Unmount route listeners before disposing their owner.
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pumpAndSettle();

        router.dispose();

        // A disposed ChangeNotifier rejects new listeners.
        expect(() => viewModel.addListener(noopListener), throwsFlutterError);

        // Repeated owner disposal must not double-dispose the ViewModel or the
        // router's own already-disposed resources.
        expect(router.dispose, returnsNormally);
        expect(() => viewModel.addListener(noopListener), throwsFlutterError);
      },
    );

    testWidgets('disposing one router disposes only its own selection session', (
      tester,
    ) async {
      final firstRouter = createAppRouter();
      final secondRouter = createAppRouter();
      addTearDown(firstRouter.dispose);
      addTearDown(secondRouter.dispose);

      await pumpRouter(tester, firstRouter);
      firstRouter.go('/package/$_owambe');
      await tester.pumpAndSettle();
      await tapSelectionControl(tester, 'Select Package');

      final firstViewModel = selectionViewModelFor(tester);
      expect(firstViewModel.isSelected(_owambe), isTrue);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
      firstRouter.dispose();

      expect(
        () => firstViewModel.addListener(noopListener),
        throwsFlutterError,
      );

      // A separately created router session owns a distinct live ViewModel and
      // starts with no packages selected.
      await pumpRouter(tester, secondRouter);
      secondRouter.go('/package/$_owambe');
      await tester.pumpAndSettle();
      await showSelectionControl(tester);

      final secondViewModel = selectionViewModelFor(tester);
      expect(secondViewModel, isNot(same(firstViewModel)));
      expect(secondViewModel.selectedPackageIds, isEmpty);
      expect(find.text('Select Package'), findsOneWidget);
      expect(() {
        secondViewModel.addListener(noopListener);
        secondViewModel.removeListener(noopListener);
      }, returnsNormally);

      // The second session remains usable after the first session is disposed.
      await tapSelectionControl(tester, 'Select Package');
      expect(secondViewModel.isSelected(_owambe), isTrue);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      'selection survives leaving package details for a non-package route and returning in the same session',
      (tester) async {
        final router = createAppRouter();
        addTearDown(router.dispose);

        await pumpRouter(tester, router);
        router.go('/package/$_owambe');
        await tester.pumpAndSettle();
        await tapSelectionControl(tester, 'Select Package');

        final viewModel = selectionViewModelFor(tester);

        // Leave Package Details entirely so the route provider subtree unmounts.
        router.go(AppRoutes.shell);
        await tester.pumpAndSettle();
        expect(find.byType(PromotionalPackageDetailsScreen), findsNothing);

        router.go('/package/$_family');
        await tester.pumpAndSettle();
        await showSelectionControl(tester);

        expect(selectionViewModelFor(tester), same(viewModel));
        expect(selectionViewModelFor(tester).isSelected(_owambe), isTrue);
        expect(selectionViewModelFor(tester).isSelected(_family), isFalse);

        router.go('/package/$_owambe');
        await tester.pumpAndSettle();
        await showSelectionControl(tester);
        expect(find.text('Selected'), findsOneWidget);
      },
    );
  });

  group('Promotional package listing-card expansion', () {
    testWidgets('AC-007: included-product information starts collapsed', (
      tester,
    ) async {
      await pumpListing(tester);

      expect(find.text('Show included products'), findsNWidgets(3));
      expect(find.text('Hide included products'), findsNothing);
      expect(
        find.byKey(
          const ValueKey<String>('expanded_included_products_$_owambe'),
        ),
        findsNothing,
      );
      expect(
        find.byKey(
          const ValueKey<String>('expanded_included_products_$_family'),
        ),
        findsNothing,
      );
      expect(
        find.byKey(
          const ValueKey<String>('expanded_included_products_$_weekend'),
        ),
        findsNothing,
      );
    });

    testWidgets(
      'AC-008 and AC-009: expanding displays fixed contents and collapsing hides them',
      (tester) async {
        await pumpListing(tester);

        await tapListingToggle(tester, _owambe);

        final expanded = find.byKey(
          const ValueKey<String>('expanded_included_products_$_owambe'),
        );
        expect(expanded, findsOneWidget);
        expect(
          find.descendant(of: expanded, matching: find.text('Frozen Beef')),
          findsOneWidget,
        );
        expect(
          find.descendant(of: expanded, matching: find.text('2kg')),
          findsWidgets,
        );
        expect(
          find.descendant(of: expanded, matching: find.text('Frozen Chicken')),
          findsOneWidget,
        );
        expect(
          find.descendant(of: expanded, matching: find.text('Turkey Wings')),
          findsOneWidget,
        );
        expect(
          find.descendant(of: expanded, matching: find.text('Frozen Fish')),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: expanded,
            matching: find.text('Mixed Vegetables'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(of: expanded, matching: find.text('1 pack')),
          findsOneWidget,
        );
        expect(find.text('Hide included products'), findsOneWidget);
        expect(find.text('Package Details'), findsNothing);
        expect(find.byType(TextField), findsNothing);

        await tapListingToggle(tester, _owambe);
        expect(expanded, findsNothing);
        expect(find.text('Show included products'), findsNWidgets(3));
      },
    );

    testWidgets(
      'AC-010: expansion state is independent between listing cards',
      (tester) async {
        await pumpListing(tester);

        await tapListingToggle(tester, _owambe);

        expect(
          find.byKey(
            const ValueKey<String>('expanded_included_products_$_owambe'),
          ),
          findsOneWidget,
        );
        expect(
          find.byKey(
            const ValueKey<String>('expanded_included_products_$_family'),
          ),
          findsNothing,
        );
        expect(
          find.byKey(
            const ValueKey<String>('expanded_included_products_$_weekend'),
          ),
          findsNothing,
        );

        await tapListingToggle(tester, _family);

        expect(
          find.byKey(
            const ValueKey<String>('expanded_included_products_$_owambe'),
          ),
          findsOneWidget,
        );
        expect(
          find.byKey(
            const ValueKey<String>('expanded_included_products_$_family'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(
              const ValueKey<String>('expanded_included_products_$_family'),
            ),
            matching: find.text('Frozen Shrimp'),
          ),
          findsOneWidget,
        );

        await tapListingToggle(tester, _owambe);

        expect(
          find.byKey(
            const ValueKey<String>('expanded_included_products_$_owambe'),
          ),
          findsNothing,
        );
        expect(
          find.byKey(
            const ValueKey<String>('expanded_included_products_$_family'),
          ),
          findsOneWidget,
        );
      },
    );

    testWidgets('AC-011: expansion does not change package-selection state', (
      tester,
    ) async {
      final selection = PackageSelectionViewModel()..toggleSelection(_owambe);
      await pumpListing(tester, selectionViewModel: selection);

      await tapListingToggle(tester, _owambe);
      expect(
        find.byKey(
          const ValueKey<String>('expanded_included_products_$_owambe'),
        ),
        findsOneWidget,
      );
      expect(selection.selectedPackageIds, <String>{_owambe});
      expect(find.text('Selected'), findsNothing);

      await tapListingToggle(tester, _owambe);
      expect(selection.selectedPackageIds, <String>{_owambe});

      selection.dispose();
    });

    testWidgets('AC-014: existing listing presentation remains intact', (
      tester,
    ) async {
      await pumpListing(tester);

      expect(find.text('Promotional Packages'), findsOneWidget);
      expect(find.text('Available Packages'), findsOneWidget);
      expect(find.text('3 packages'), findsOneWidget);
      expect(find.text('Owambe Pack'), findsOneWidget);
      expect(find.text('Family Feast Bundle'), findsOneWidget);
      expect(find.text('Weekend Snack Pack'), findsOneWidget);
      expect(find.text('₦145,000'), findsOneWidget);
      expect(find.text('SAVE ₦25,000'), findsWidgets);

      await tester.scrollUntilVisible(
        find.text('No packages available'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(find.text('No packages available'), findsOneWidget);
    });
  });
}
