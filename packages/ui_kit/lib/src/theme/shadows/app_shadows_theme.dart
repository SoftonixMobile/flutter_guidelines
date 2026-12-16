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
}) extends ThemeExtension<AppShadowsTheme> with _$AppShadowsThemeTailorMixin {
  factory light() => AppShadowsTheme._fromColor(AppColors.black10);

  factory dark() => AppShadowsTheme._fromColor(AppColors.black40);

  factory _fromColor(Color color) => AppShadowsTheme(
    sm: [BoxShadow(color: color, offset: const Offset(0, 1), blurRadius: 3)],
    md: [BoxShadow(color: color, offset: const Offset(0, 4), blurRadius: 12)],
    lg: [BoxShadow(color: color, offset: const Offset(0, 10), blurRadius: 28)],
    glass: const [
      BoxShadow(color: Color(0x0F000000), blurRadius: 4),
      BoxShadow(color: Color(0x17000000), offset: Offset(0, 2), blurRadius: 8),
      BoxShadow(color: Color(0x08000000), offset: Offset(0, 1), blurRadius: 2),
    ],
  );
}
