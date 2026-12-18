import 'package:material_ui/material_ui.dart';
import 'package:theme_tailor_annotation/theme_tailor_annotation.dart';

import 'package:ui_kit/src/theme/colors/app_colors_theme.dart';
import 'package:ui_kit/src/theme/encoders.dart';

part 'app_shadows_theme.tailor.dart';

@TailorMixin(themeGetter: .none)
class const AppShadowsTheme({
  @override @BoxShadowsEncoder() required final List<BoxShadow> sm,
  @override @BoxShadowsEncoder() required final List<BoxShadow> md,
  @override @BoxShadowsEncoder() required final List<BoxShadow> lg,
  @override @BoxShadowsEncoder() required final List<BoxShadow> glass,
  @override @BoxShadowsEncoder() required final List<BoxShadow> accent,
}) extends ThemeExtension<AppShadowsTheme> with _$AppShadowsThemeTailorMixin {
  factory fromColors(AppColorsTheme colors) {
    final AppColorsTheme(:shadow, :accentGlow) = colors;

    return AppShadowsTheme(
      sm: [BoxShadow(color: shadow, offset: const Offset(0, 1), blurRadius: 3)],
      md: [
        BoxShadow(color: shadow, offset: const Offset(0, 4), blurRadius: 12),
      ],
      lg: [
        BoxShadow(color: shadow, offset: const Offset(0, 10), blurRadius: 28),
      ],
      glass: [
        BoxShadow(color: shadow.withValues(alpha: 0.06), blurRadius: 4),
        BoxShadow(
          color: shadow.withValues(alpha: 0.09),
          offset: const Offset(0, 2),
          blurRadius: 8,
        ),
        BoxShadow(
          color: shadow.withValues(alpha: 0.03),
          offset: const Offset(0, 1),
          blurRadius: 2,
        ),
      ],
      accent: [
        BoxShadow(
          color: accentGlow,
          offset: const Offset(0, 4),
          blurRadius: 16,
        ),
      ],
    );
  }
}
