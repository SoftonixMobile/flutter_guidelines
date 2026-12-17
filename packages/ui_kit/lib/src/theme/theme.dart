import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/index.dart';

abstract final class AppTheme() {
  static ThemeData light({String? fontFamily}) => _build(
    brightness: .light,
    fontFamily: fontFamily,
    colors: AppColorsTheme.light(),
    shadows: AppShadowsTheme.light(),
    gradients: AppGradientsTheme.light(),
  );

  static ThemeData dark({String? fontFamily}) => _build(
    brightness: .dark,
    fontFamily: fontFamily,
    colors: AppColorsTheme.dark(),
    shadows: AppShadowsTheme.dark(),
    gradients: AppGradientsTheme.dark(),
  );

  static ThemeData _build({
    required Brightness brightness,
    required String? fontFamily,
    required AppColorsTheme colors,
    required AppShadowsTheme shadows,
    required AppGradientsTheme gradients,
  }) {
    final typography = AppTypographyTheme.fromFontFamily(
      fontFamily: fontFamily,
    );

    return ThemeData(
      brightness: brightness,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: colors.background,
      textTheme: TextTheme(
        bodyMedium: typography.bodyLg.withColor(colors.textPrimary),
      ),
      iconTheme: IconThemeData(color: colors.textPrimary),
      colorScheme: .fromSeed(
        seedColor: colors.primary,
        brightness: brightness,
        primary: colors.primary,
        onPrimary: colors.onPrimary,
        error: colors.danger,
        surface: colors.surface,
        onSurface: colors.textPrimary,
        outline: colors.border,
        shadow: colors.shadow,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colors.background,
        foregroundColor: colors.textPrimary,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: colors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppRadius.md),
          side: colors.borderSide,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colors.border,
        thickness: AppBorderWidth.thin,
        space: AppSpacing.lg,
      ),
      extensions: [colors, typography, shadows, gradients],
    );
  }
}
