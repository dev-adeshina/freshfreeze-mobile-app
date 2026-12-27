import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';

/// A reusable rounded image container for product images.
///
/// Displays a placeholder icon when no image is provided.
class AppImageContainer extends StatelessWidget {
  const AppImageContainer({
    super.key,
    this.image,
    this.width,
    this.height,
    this.borderRadius = 12,
    this.placeholderIcon = Icons.image_outlined,
  });

  final ImageProvider? image;
  final double? width;
  final double? height;
  final double borderRadius;
  final IconData placeholderIcon;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        width: width,
        height: height,
        color: AppColors.iceBlue,
        child: image != null
            ? Image(
                image: image!,
                fit: BoxFit.cover,
                width: width,
                height: height,
              )
            : Center(
                child: Icon(
                  placeholderIcon,
                  color: AppColors.secondaryText,
                  size: 32,
                ),
              ),
      ),
    );
  }
}
