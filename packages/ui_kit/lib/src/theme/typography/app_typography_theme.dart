import 'package:material_ui/material_ui.dart';
import 'package:theme_tailor_annotation/theme_tailor_annotation.dart';

import 'package:ui_kit/src/theme/typography/app_typography.dart';

part 'app_typography_theme.tailor.dart';

@TailorMixin(themeGetter: .none)
class const AppTypographyTheme({
  @override required final TextStyle displayLg,
  @override required final TextStyle displaySm,
  @override required final TextStyle titleLg,
  @override required final TextStyle titleSm,
  @override required final TextStyle bodyLg,
  @override required final TextStyle bodySm,
  @override required final TextStyle captionLg,
  @override required final TextStyle captionSm,
}) extends ThemeExtension<AppTypographyTheme>
    with _$AppTypographyThemeTailorMixin {
  factory fromFontFamily({
    String? fontFamily,
  }) {
    return AppTypographyTheme(
      displayLg: AppTypography.displayLg(fontFamily: fontFamily),
      displaySm: AppTypography.displaySm(fontFamily: fontFamily),
      titleLg: AppTypography.titleLg(fontFamily: fontFamily),
      titleSm: AppTypography.titleSm(fontFamily: fontFamily),
      bodyLg: AppTypography.bodyLg(fontFamily: fontFamily),
      bodySm: AppTypography.bodySm(fontFamily: fontFamily),
      captionLg: AppTypography.captionLg(fontFamily: fontFamily),
      captionSm: AppTypography.captionSm(fontFamily: fontFamily),
    );
  }
}
