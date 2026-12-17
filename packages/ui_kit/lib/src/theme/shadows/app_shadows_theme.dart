import 'package:material_ui/material_ui.dart';
import 'package:theme_tailor_annotation/theme_tailor_annotation.dart';

import 'package:ui_kit/src/theme/colors/app_colors.dart';
import 'package:ui_kit/src/theme/encoders.dart';

part 'app_shadows_theme.tailor.dart';

@TailorMixin(themeGetter: .none)
class const AppShadowsTheme({
  @override @BoxShadowsEncoder() required final List<BoxShadow> sm,
  @override @BoxShadowsEncoder() required final List<BoxShadow> md,
  @override @BoxShadowsEncoder() required final List<BoxShadow> lg,
  @override @BoxShadowsEncoder() required final List<BoxShadow> glass,

  /// A coloured glow for highlighted content, drawn with the accent colour.
  @override @BoxShadowsEncoder() required final List<BoxShadow> accent,
}) extends ThemeExtension<AppShadowsTheme> with _$AppShadowsThemeTailorMixin {
  factory light() => AppShadowsTheme._fromColors(
    color: AppColors.black10,
    accent: AppColors.accent500.withValues(alpha: 0.3),
  );

  factory dark() => AppShadowsTheme._fromColors(
    color: AppColors.black40,
    accent: AppColors.accent400.withValues(alpha: 0.4),
  );

  factory _fromColors({
    required Color color,
    required Color accent,
  }) => AppShadowsTheme(
    sm: [BoxShadow(color: color, offset: const Offset(0, 1), blurRadius: 3)],
    md: [BoxShadow(color: color, offset: const Offset(0, 4), blurRadius: 12)],
    lg: [BoxShadow(color: color, offset: const Offset(0, 10), blurRadius: 28)],
    glass: const [
      BoxShadow(color: Color(0x0F000000), blurRadius: 4),
      BoxShadow(color: Color(0x17000000), offset: Offset(0, 2), blurRadius: 8),
      BoxShadow(color: Color(0x08000000), offset: Offset(0, 1), blurRadius: 2),
    ],
    accent: [
      BoxShadow(color: accent, offset: const Offset(0, 4), blurRadius: 16),
    ],
  );
}
