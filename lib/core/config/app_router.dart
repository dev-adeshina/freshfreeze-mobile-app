import 'package:freshfreeze/ui/features/auth/otp_verification_screen.dart';
import 'package:freshfreeze/ui/features/auth/phone_number_entry_screen.dart';
import 'package:freshfreeze/ui/features/auth/view_models/otp_verification_view_model.dart';
import 'package:freshfreeze/ui/features/auth/view_models/phone_number_entry_view_model.dart';
import 'package:freshfreeze/ui/features/checkout/checkout_screen.dart';
import 'package:freshfreeze/ui/features/notifications/notifications_screen.dart';
import 'package:freshfreeze/ui/features/orders/order_detail_screen.dart';
import 'package:freshfreeze/ui/features/packages/promotional_packages_screen.dart';
import 'package:freshfreeze/ui/features/packages/view_models/package_selection_view_model.dart';
import 'package:freshfreeze/ui/features/product_details/product_details_screen.dart';
import 'package:freshfreeze/ui/features/quotation_requests/quotation_requests_screen.dart';
import 'package:freshfreeze/ui/core/widgets/app_shell.dart';
import 'package:freshfreeze/ui/core/widgets/route_not_found_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

/// Central route definitions for the Fresh Freeze application.
///
/// Routes are defined here rather than scattered across widgets so that
/// navigation destinations remain consistent and easy to audit
/// (see docs/CODING_STANDARDS.md, section 10).
///
/// All route paths and destinations are derived from the implemented Unit 001
/// screens and the approved primary navigation sections
/// (Home, Shop, Cart, Orders, Account) in docs/UI_CONTEXT.md.
GoRouter createAppRouter() {
  // Session-scoped temporary package selection state, created once per router
  // instance so it survives navigation between package detail screens without
  // persisting across application restarts. The router instance owns it and
  // disposes it when the router session ends.
  final packageSelectionViewModel = PackageSelectionViewModel();

  return _AppGoRouter(
    packageSelectionViewModel: packageSelectionViewModel,
    initialLocation: AppRoutes.phoneEntry,
    errorBuilder: (BuildContext state, GoRouterState routerState) {
      return const RouteNotFoundScreen();
    },
    routes: <RouteBase>[
      // Authentication entry points (no authentication guards in this unit).
      GoRoute(
        path: AppRoutes.phoneEntry,
        builder: (BuildContext context, GoRouterState state) {
          return ChangeNotifierProvider(
            create: (_) => PhoneNumberEntryViewModel(),
            child: const PhoneNumberEntryScreen(),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.otp,
        builder: (BuildContext context, GoRouterState state) {
          return ChangeNotifierProvider(
            create: (_) => OtpVerificationViewModel(),
            child: const OtpVerificationScreen(),
          );
        },
      ),
      // Application shell with the primary bottom-navigation sections.
      GoRoute(
        path: AppRoutes.shell,
        builder: (BuildContext context, GoRouterState state) {
          return const AppShell();
        },
      ),
      // Parameterised routes resolved from local mock data.
      GoRoute(
        path: '${AppRoutes.order}/:orderId',
        builder: (BuildContext context, GoRouterState state) {
          final orderId = state.pathParameters['orderId'];
          if (orderId == null || orderId.isEmpty) {
            return const RouteNotFoundScreen();
          }
          return OrderDetailScreen(orderId: orderId);
        },
      ),
      GoRoute(
        path: '${AppRoutes.package}/:packageId',
        builder: (BuildContext context, GoRouterState state) {
          final packageId = state.pathParameters['packageId'];
          if (packageId == null || packageId.isEmpty) {
            return const RouteNotFoundScreen();
          }
          return ChangeNotifierProvider<PackageSelectionViewModel>.value(
            value: packageSelectionViewModel,
            child: PromotionalPackageDetailsScreen(packageId: packageId),
          );
        },
      ),
      // Product Details route pushed above the application shell.
      GoRoute(
        path: AppRoutes.productDetailsPath(':productId'),
        builder: (BuildContext context, GoRouterState state) {
          final productId = state.pathParameters['productId'];
          if (productId == null || productId.isEmpty) {
            return const RouteNotFoundScreen();
          }
          return ProductDetailsScreen(productId: productId);
        },
      ),
      // Standalone feature screens reached through navigation actions.
      GoRoute(
        path: AppRoutes.checkout,
        builder: (BuildContext context, GoRouterState state) {
          return const CheckoutScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.notifications,
        builder: (BuildContext context, GoRouterState state) {
          return const NotificationsScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.quotations,
        builder: (BuildContext context, GoRouterState state) {
          return const QuotationRequestsScreen();
        },
      ),
    ],
  );
}

/// Application [GoRouter] that owns the session-scoped package-selection
/// ViewModel created by [createAppRouter].
///
/// The ViewModel is shared with package detail routes through
/// `ChangeNotifierProvider.value`, which exposes an existing instance without
/// disposing it. This router is therefore its single lifecycle owner and
/// disposes it exactly once when [dispose] is called.
class _AppGoRouter extends GoRouter {
  _AppGoRouter({
    required List<RouteBase> routes,
    required super.initialLocation,
    required super.errorBuilder,
    required this.packageSelectionViewModel,
  }) : super.routingConfig(
         routingConfig: _StaticRoutingConfig(RoutingConfig(routes: routes)),
       );

  final PackageSelectionViewModel packageSelectionViewModel;

  bool _isDisposed = false;

  @override
  void dispose() {
    if (_isDisposed) {
      return;
    }
    _isDisposed = true;
    packageSelectionViewModel.dispose();
    super.dispose();
  }
}

/// Immutable routing configuration for [_AppGoRouter], equivalent to the
/// fixed configuration created internally by GoRouter's default constructor.
class _StaticRoutingConfig implements ValueListenable<RoutingConfig> {
  const _StaticRoutingConfig(this.value);

  @override
  final RoutingConfig value;

  @override
  void addListener(VoidCallback listener) {}

  @override
  void removeListener(VoidCallback listener) {}
}

final GoRouter appRouter = createAppRouter();

/// Approved route paths for the application.
class AppRoutes {
  const AppRoutes._();

  static const String phoneEntry = '/';
  static const String otp = '/otp';
  static const String shell = '/shell';
  static const String order = '/order';
  static const String package = '/package';
  static const String product = '/product';
  static const String checkout = '/checkout';
  static const String notifications = '/notifications';
  static const String quotations = '/quotations';

  /// Product Details path for a stable product ID.
  ///
  /// Route paths and parameters are owned by 002.001; callers hand off the
  /// product ID rather than constructing this path themselves.
  static String productDetailsPath(String productId) =>
      '${AppRoutes.product}/$productId';
}
