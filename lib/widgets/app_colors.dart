import 'package:flutter/material.dart';

/// AppColors provides a centralized color palette for the MedStore app.
class AppColors {
  // Primary brand colors
  static const Color primary = Color(0xFF0F6E5C); // Teal/dark green
  static const Color primaryLight = Color(0xFF7ED7C1); // Light teal
  static const Color secondary = Color(0xFF5E8B7E); // Slightly muted teal

  // Background colors
  static const Color background = Color(0xFFF3F8F7); // Very light mint/off-white
  static const Color surface = Color(0xFFFFFFFF); // White
  static const Color surfaceVariant = Color(0xFFF8FCFA);

  // Text colors
  static const Color heading = Color(0xFF1E3A34); // Dark green
  static const Color body = Color(0xFF4B6B63); // Muted green
  static const Color muted = Color(0xFF6F8A81); // Light gray-green

  // States
  static const Color success = Color(0xFF28A745);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFDC3545);

  // Status badges
  static const Color green = Color(0xFF28A745);
  static const Color red = Color(0xFFDC3545);
  static const Color gray = Color(0xFF6C757D);

  // Gradients
  static const LinearGradient promoGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF5EE1C3), Color(0xFF0F6E5C)],
  );

  // Shadows
  static final BoxShadow cardShadow = BoxShadow(
    color: Colors.black.withValues(alpha: 0.05),
    blurRadius: 16,
    offset: const Offset(0, 8),
  );

  static final BoxShadow cardShadowStrong = BoxShadow(
    color: Colors.black.withValues(alpha: 0.12),
    blurRadius: 20,
    offset: const Offset(0, 12),
  );
}