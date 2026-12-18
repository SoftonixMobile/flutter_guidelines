import 'package:material_ui/material_ui.dart';
import 'package:theme_tailor_annotation/theme_tailor_annotation.dart';

import 'package:ui_kit/src/theme/colors/app_colors.dart';

part 'app_colors_theme.tailor.dart';

@TailorMixin(themeGetter: .none)
class const AppColorsTheme({
  @override required final Color primary,
  @override required final Color primarySubtle,
  @override required final Color onPrimary,
  @override required final Color accent,
  @override required final Color accentGlow,
  @override required final Color success,
  @override required final Color danger,
  @override required final Color grey,
  @override required final Color background,
  @override required final Color surface,
  @override required final Color surfaceMuted,
  @override required final Color textPrimary,
  @override required final Color textSecondary,
  @override required final Color border,
  @override required final Color shadow,
  @override required final Color scrim,
  @override required final Color pressedOverlay,
  @override required final Color transparent,
  @override required final Color highlight,
}) extends ThemeExtension<AppColorsTheme> with _$AppColorsThemeTailorMixin {
  factory light() => AppColorsTheme(
    primary: AppColors.primary500,
    primarySubtle: AppColors.primary50,
    onPrimary: AppColors.white,
    accent: AppColors.accent500,
    accentGlow: AppColors.accent500.withValues(alpha: 0.3),
    success: AppColors.success,
    danger: AppColors.danger,
    grey: AppColors.grey500,
    background: AppColors.grey50,
    surface: AppColors.white,
    surfaceMuted: AppColors.grey100,
    textPrimary: AppColors.grey900,
    textSecondary: AppColors.grey500,
    border: AppColors.grey200,
    shadow: AppColors.black10,
    scrim: AppColors.black40,
    pressedOverlay: AppColors.black10,
    transparent: AppColors.transparent,
    highlight: AppColors.white,
  );

  factory dark() => AppColorsTheme(
    primary: AppColors.primary400,
    primarySubtle: AppColors.primary900,
    onPrimary: AppColors.white,
    accent: AppColors.accent400,
    accentGlow: AppColors.accent400.withValues(alpha: 0.4),
    success: AppColors.success,
    danger: AppColors.danger,
    grey: AppColors.grey400,
    background: AppColors.grey900,
    surface: AppColors.grey800,
    surfaceMuted: AppColors.grey700,
    textPrimary: AppColors.grey100,
    textSecondary: AppColors.grey400,
    border: AppColors.grey700,
    shadow: AppColors.black40,
    scrim: AppColors.black40,
    pressedOverlay: AppColors.black10,
    transparent: AppColors.transparent,
    highlight: AppColors.white,
  );
}
