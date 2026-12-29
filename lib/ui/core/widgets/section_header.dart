import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_typography.dart';

/// A reusable section header that follows the Fresh Freeze typography scale.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.trailing,
  });

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final Widget? trailingWidget = trailing;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            title,
            style: AppTypography.sectionTitle,
          ),
        ),
        if (trailingWidget != null) trailingWidget,
      ],
    );
  }
}
