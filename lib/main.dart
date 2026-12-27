import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'ui/core/widgets/app_shell.dart';

void main() {
  runApp(const FreshFreezeApp());
}

/// Root application widget for Fresh Freeze.
class FreshFreezeApp extends StatelessWidget {
  const FreshFreezeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fresh Freeze',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const AppShell(),
    );
  }
}