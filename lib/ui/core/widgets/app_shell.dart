import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../features/catalogue/catalogue_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/orders/orders_screen.dart';

/// Placeholder destination shown until the corresponding feature screen
/// is implemented in a later sub-unit.
class _PlaceholderDestination extends StatelessWidget {
  const _PlaceholderDestination({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.construction_rounded,
              size: 48,
              color: AppColors.secondaryText,
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: AppTypography.sectionTitle,
            ),
            const SizedBox(height: 8),
            Text(
              'This screen will be implemented in a later sub-unit.',
              textAlign: TextAlign.center,
              style: AppTypography.supporting,
            ),
          ],
        ),
      ),
    );
  }
}

/// Visual application shell with a bottom navigation bar.
///
/// This is a presentation-only shell. Real navigation logic, routing,
/// and authentication guards are introduced in later units.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  static const _destinations = <_NavDestination>[
    _NavDestination(
      label: 'Home',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
    ),
    _NavDestination(
      label: 'Shop',
      icon: Icons.storefront_outlined,
      selectedIcon: Icons.storefront,
    ),
    _NavDestination(
      label: 'Cart',
      icon: Icons.shopping_cart_outlined,
      selectedIcon: Icons.shopping_cart,
    ),
    _NavDestination(
      label: 'Orders',
      icon: Icons.receipt_long_outlined,
      selectedIcon: Icons.receipt_long,
    ),
    _NavDestination(
      label: 'Account',
      icon: Icons.person_outlined,
      selectedIcon: Icons.person,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_destinations[_selectedIndex].label),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: const [
          HomeScreen(),
          CatalogueScreen(),
          _PlaceholderDestination(title: 'Cart'),
          OrdersScreen(),
          _PlaceholderDestination(title: 'Account'),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: _destinations
            .map(
              (d) => NavigationDestination(
                icon: Icon(d.icon),
                selectedIcon: Icon(d.selectedIcon),
                label: d.label,
              ),
            )
            .toList(),
      ),
    );
  }
}

class _NavDestination {
  const _NavDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}
