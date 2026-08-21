import 'package:flutter/material.dart';

/// Theme-aware colors used by the homepage.
///
/// Values come from the application's [ColorScheme], so this screen follows
/// the active light or dark theme instead of imposing a dark-only palette.
class HomeTheme {
  HomeTheme._();

  static HomePalette of(BuildContext context) => HomePalette(Theme.of(context));

  // Semantic accent colors which remain recognisable in both modes.
  static const uploadPrescriptionBadge = Color(0xFF3D9C75);
  static const consultDoctorBadge = Color(0xFF3A7BCA);
  static const askAiBadge = Color(0xFF8A4DB8);
  static const healthTrackerBadge = Color(0xFF168A8A);
  static const reorderBadge = Color(0xFFD1862D);
  static const medicinesIconColor = Color(0xFF3D9C75);
  static const doctorsIconColor = Color(0xFF3A7BCA);
  static const labTestsIconColor = Color(0xFF8A4DB8);
  static const wellnessIconColor = Color(0xFFD13333);
  static const babyCareIconColor = Color(0xFFD63384);
  static const skinCareIconColor = Color(0xFF8A4DB8);
  static const ayurvedaIconColor = Color(0xFF3D9C75);
  static const healthProductsIconColor = Color(0xFF0F9D58);
  static const nutritionIconColor = Color(0xFFD13333);
  static const personalCareIconColor = Color(0xFFD63384);
  static const aiAssistantBadge = Color(0xFF6F42C1);
}

class HomePalette {
  const HomePalette(this._theme);

  final ThemeData _theme;

  ColorScheme get _colors => _theme.colorScheme;
  Color get background => _theme.scaffoldBackgroundColor;
  Color get card => _colors.surface;
  Color get cardBorder => _colors.outlineVariant;
  Color get primary => _colors.primary;
  Color get onPrimary => _colors.onPrimary;
  Color get textPrimary => _colors.onSurface;
  Color get textSecondary => _colors.onSurfaceVariant;
  Color get textTertiary => _colors.onSurfaceVariant.withValues(alpha: 0.75);
  Color get mutedSurface => _colors.surfaceContainer;
}
