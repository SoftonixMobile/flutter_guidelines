import 'package:material_ui/material_ui.dart';
import 'package:theme_tailor_annotation/theme_tailor_annotation.dart';

import 'package:ui_kit/src/theme/colors/app_colors_theme.dart';
import 'package:ui_kit/src/theme/encoders.dart';

part 'app_gradients_theme.tailor.dart';

@TailorMixin(themeGetter: .none)
class const AppGradientsTheme({
  @override @LinearGradientEncoder() required final LinearGradient glassShade,
  @override
  @SweepGradientEncoder()
  required final SweepGradient glassHighlightStroke,
}) extends ThemeExtension<AppGradientsTheme>
    with _$AppGradientsThemeTailorMixin {
  factory fromColors(AppColorsTheme colors) {
    final AppColorsTheme(shadow: shadeTint, :highlight) = colors;

    return AppGradientsTheme(
      glassShade: LinearGradient(
        begin: .topCenter,
        end: .bottomCenter,
        colors: [
          shadeTint.withValues(alpha: 0.03),
          shadeTint.withValues(alpha: 0),
        ],
        stops: const [0, 0.8],
      ),
      glassHighlightStroke: SweepGradient(
        colors: [
          highlight.withValues(alpha: 0.5),
          highlight.withValues(alpha: 0.8),
          highlight.withValues(alpha: 0.5),
          highlight.withValues(alpha: 0.15),
          highlight.withValues(alpha: 0.5),
          highlight.withValues(alpha: 0.95),
          highlight.withValues(alpha: 0.5),
          highlight.withValues(alpha: 0.15),
          highlight.withValues(alpha: 0.5),
        ],
        stops: const [0, 0.125, 0.25, 0.375, 0.5, 0.625, 0.75, 0.875, 1],
      ),
    );
  }
}
