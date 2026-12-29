import 'package:freshfreeze/core/config/app_router.dart';
import 'package:freshfreeze/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const FreshFreezeApp());
}

/// Root application widget for Fresh Freeze.
class FreshFreezeApp extends StatelessWidget {
  const FreshFreezeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Fresh Freeze',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: appRouter,
    );
  }
}
