import 'package:flutter/material.dart';
import 'package:mizan/presentation/resources/color_manager.dart';

/// لوحة ألوان واعية بالثيم لشاشات RaaS v2 — مبنية بالكامل من توكنز
/// [ColorManager] الحالية (التراكوتا/البرتقالي المحروق، الذهبي، الأخضر
/// الغامق، والبني الداكن للوضع الليلي) من غير أي لون مخترع جديد.
///
/// الشاشات القديمة مثبتة على ألوان فاتحة صريحة، فالوضع الداكن العام
/// لسه مش متوصل في MaterialApp؛ اللوحة دي بتقرأ سطوع الثيم الحالي،
/// فأول ما يتوصل `darkTheme` الشاشات الجديدة هتقلب لوحدها صح.
class MizanPalette {
  final Color background;
  final Color surface;
  final Color surfaceVariant;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color primary;
  final Color primaryContainer;
  final Color brandGreen;
  final Color success;
  final Color successContainer;
  final Color warning;
  final Color warningContainer;
  final Color error;
  final Color errorContainer;
  final Color shadow;

  const MizanPalette({
    required this.background,
    required this.surface,
    required this.surfaceVariant,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.primary,
    required this.primaryContainer,
    required this.brandGreen,
    required this.success,
    required this.successContainer,
    required this.warning,
    required this.warningContainer,
    required this.error,
    required this.errorContainer,
    required this.shadow,
  });

  static const MizanPalette light = MizanPalette(
    background: ColorManager.background,
    surface: ColorManager.surface,
    surfaceVariant: ColorManager.surfaceVariant,
    border: ColorManager.border,
    textPrimary: ColorManager.textPrimary,
    textSecondary: ColorManager.textSecondary,
    textTertiary: ColorManager.textTertiary,
    primary: ColorManager.primary,
    primaryContainer: ColorManager.lightPrimary,
    brandGreen: ColorManager.brandGreen,
    success: ColorManager.success,
    successContainer: ColorManager.successContainer,
    warning: ColorManager.warning,
    warningContainer: ColorManager.warningContainer,
    error: ColorManager.error,
    errorContainer: ColorManager.errorContainer,
    shadow: ColorManager.shadowDark,
  );

  /// بني داكن رايق (#161312/#25201E) مع نفس التراكوتا والذهبي،
  /// وحاويات دلالية بشفافية من نفس اللون عشان ما تلمعش في الضلمة.
  static final MizanPalette dark = MizanPalette(
    background: ColorManager.darkBackground,
    surface: ColorManager.darkSurface,
    surfaceVariant: ColorManager.darkSurfaceVariant,
    border: ColorManager.darkBorder,
    textPrimary: ColorManager.darkTextPrimary,
    textSecondary: ColorManager.darkTextSecondary,
    textTertiary: ColorManager.darkTextSecondary,
    primary: ColorManager.primary,
    primaryContainer: ColorManager.darkPrimary.withValues(alpha: 0.28),
    brandGreen: ColorManager.cFF90DFC6,
    success: ColorManager.cFF90DFC6,
    successContainer: ColorManager.success.withValues(alpha: 0.30),
    warning: ColorManager.secondary,
    warningContainer: ColorManager.secondary.withValues(alpha: 0.20),
    error: ColorManager.cFFFFD4C8,
    errorContainer: ColorManager.error.withValues(alpha: 0.32),
    shadow: ColorManager.shadowDark,
  );

  static MizanPalette of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;
}

extension MizanPaletteContext on BuildContext {
  MizanPalette get mizan => MizanPalette.of(this);
}
