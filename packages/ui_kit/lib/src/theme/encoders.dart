import 'package:material_ui/material_ui.dart';
import 'package:theme_tailor_annotation/theme_tailor_annotation.dart';

/// theme_tailor lerps unknown types by snapping at `t = 0.5`. These encoders
/// make shadows and gradients animate smoothly on theme changes.
class const BoxShadowsEncoder() extends ThemeEncoder<List<BoxShadow>> {
  @override
  List<BoxShadow> lerp(List<BoxShadow> a, List<BoxShadow> b, double t) =>
      BoxShadow.lerpList(a, b, t)!;
}

class const LinearGradientEncoder() extends ThemeEncoder<LinearGradient> {
  @override
  LinearGradient lerp(LinearGradient a, LinearGradient b, double t) =>
      LinearGradient.lerp(a, b, t)!;
}

class const SweepGradientEncoder() extends ThemeEncoder<SweepGradient> {
  @override
  SweepGradient lerp(SweepGradient a, SweepGradient b, double t) =>
      SweepGradient.lerp(a, b, t)!;
}
