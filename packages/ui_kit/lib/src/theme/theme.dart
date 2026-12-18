import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/app_spacing_scale.dart';
import 'package:ui_kit/src/theme/index.dart';

abstract final class AppTheme() {
  static ThemeData light({String? fontFamily}) =>
      fromColors(AppColorsTheme.light(), fontFamily: fontFamily);

  static ThemeData dark({String? fontFamily}) =>
      fromColors(AppColorsTheme.dark(), fontFamily: fontFamily);

  static ThemeData fromColors(AppColorsTheme colors, {String? fontFamily}) {
    final brightness = ThemeData.estimateBrightnessForColor(colors.background);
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
        space: AppSpacingScale.lg,
      ),
      extensions: [
        colors,
        typography,
        AppShadowsTheme.fromColors(colors),
        AppGradientsTheme.fromColors(colors),
      ],
    );
  }
}
