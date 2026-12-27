import 'package:material_ui/material_ui.dart';

/// Central colour palette for the Fresh Freeze application.
abstract final class AppColors {
  AppColors._();

  // Brand colours
  static const Color primaryBlue = Color(0xFF0878E8);
  static const Color deepBlue = Color(0xFF075BB5);
  static const Color navy = Color(0xFF142B4A);

  // Background colours
  static const Color iceBlue = Color(0xFFEAF4FF);
  static const Color paleBlue = Color(0xFFF4F8FD);
  static const Color white = Color(0xFFFFFFFF);

  // Text colours
  static const Color primaryText = Color(0xFF1C2D45);
  static const Color secondaryText = Color(0xFF718096);

  // Structural colours
  static const Color border = Color(0xFFDFE8F2);

  // Feedback colours
  static const Color successGreen = Color(0xFF16A36A);
  static const Color warningAmber = Color(0xFFE5A323);
  static const Color errorRed = Color(0xFFDC4545);
}