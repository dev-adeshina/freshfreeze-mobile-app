import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';

/// Visual variants for [AppBadge].
enum AppBadgeVariant { success, warning, error, info }

/// A reusable status badge with a soft background and status colour.
class AppBadge extends StatelessWidget {
  const AppBadge({
    super.key,
    required this.label,
    this.variant = AppBadgeVariant.info,
  });

  final String label;
  final AppBadgeVariant variant;

  Color get _background {
    switch (variant) {
      case AppBadgeVariant.success:
        return AppColors.successGreen.withValues(alpha: 0.12);
      case AppBadgeVariant.warning:
        return AppColors.warningAmber.withValues(alpha: 0.12);
      case AppBadgeVariant.error:
        return AppColors.errorRed.withValues(alpha: 0.12);
      case AppBadgeVariant.info:
        return AppColors.iceBlue;
    }
  }

  Color get _foreground {
    switch (variant) {
      case AppBadgeVariant.success:
        return AppColors.successGreen;
      case AppBadgeVariant.warning:
        return AppColors.warningAmber;
      case AppBadgeVariant.error:
        return AppColors.errorRed;
      case AppBadgeVariant.info:
        return AppColors.primaryBlue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: _foreground,
        ),
      ),
    );
  }
}
