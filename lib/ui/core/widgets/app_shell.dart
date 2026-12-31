import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/config/app_router.dart';
import '../../../data/models/product.dart';
import '../../features/cart/cart_screen.dart';
import '../../features/catalogue/catalogue_screen.dart';
import '../../features/catalogue/view_models/catalogue_browsing_view_model.dart';
import '../../features/home/home_screen.dart';
import '../../features/home/view_models/home_browsing_view_model.dart';
import '../../features/orders/orders_screen.dart';
import '../../features/profile/profile_screen.dart';

/// Visual application shell with a bottom navigation bar.
///
/// This is a presentation-only shell wired to the application's GoRouter
/// routes. Real navigation logic and authentication guards are introduced
/// in later units.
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
        children: [
          ChangeNotifierProvider(
            create: (_) => HomeBrowsingViewModel(),
            child: const HomeScreen(),
          ),
          ChangeNotifierProvider(
            create: (_) => CatalogueBrowsingViewModel(),
            child: CatalogueScreen(
              onProductSelected: (product) =>
                  _handleCatalogueProductSelection(context, product),
            ),
          ),
          const CartScreen(),
          const OrdersScreen(),
          const ProfileScreen(),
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

  /// 002.004 catalogue-product selection and product-ID handoff.
  ///
  /// Receives the selected catalogue product, obtains its stable ID, and
  /// passes that ID to the 002.001 Product Details navigation action.
  /// Missing or empty IDs are ignored so navigation never receives an
  /// invalid identifier.
  void _handleCatalogueProductSelection(BuildContext context, Product product) {
    final productId = product.id;
    if (productId.isEmpty) {
      return;
    }
    GoRouter.of(context).push(AppRoutes.productDetailsPath(productId));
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
