import 'package:freshfreeze/core/theme/app_colors.dart';
import 'package:freshfreeze/core/theme/app_typography.dart';
import 'package:freshfreeze/ui/core/widgets/app_button.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Screen shown when a route cannot be resolved to an implemented screen.
///
/// This is the safe fallback for unknown or invalid routes required by
/// FR-007 / AC-006. It never crashes and offers a path back to a known
/// destination.
class RouteNotFoundScreen extends StatelessWidget {
  const RouteNotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paleBlue,
      appBar: AppBar(
        title: const Text('Route not found'),
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.extension_outlined,
                size: 48,
                color: AppColors.secondaryText,
              ),
              const SizedBox(height: 16),
              Text(
                'This screen is not available.',
                style: AppTypography.sectionTitle,
              ),
              const SizedBox(height: 8),
              Text(
                'The requested route could not be resolved.',
                textAlign: TextAlign.center,
                style: AppTypography.supporting,
              ),
              const SizedBox(height: 24),
              AppButton(
                label: 'Go to home',
                onPressed: () {
                  context.go('/');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
