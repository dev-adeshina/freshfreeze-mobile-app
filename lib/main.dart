import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';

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
      home: const _FoundationScreen(),
    );
  }
}

/// Temporary screen used to verify the application foundation.
///
/// This screen will be replaced by the approved application entry screen
/// in a subsequent specification.
class _FoundationScreen extends StatelessWidget {
  const _FoundationScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.ac_unit_rounded,
                size: 64,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 20),
              Text(
                'Fresh Freeze',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'Freshness preserved. Quality delivered.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}