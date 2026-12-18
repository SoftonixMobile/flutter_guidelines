import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/index.dart';

class const AppCardStyle({
  final double? radius,
  final BorderSide? border,
  final List<BoxShadow>? shadows,
  final List<BoxShadow>? pressedShadows,
}) {
  AppCardStyle merge(AppCardStyle? other) {
    if (other == null) return this;

    return AppCardStyle(
      radius: other.radius ?? radius,
      border: other.border ?? border,
      shadows: other.shadows ?? shadows,
      pressedShadows: other.pressedShadows ?? pressedShadows,
    );
  }
}

enum AppCardVariant() {
  plain,

  accent;

  AppCardStyle style(ThemeData theme) {
    final (colors, shadows) = (theme.colorsTheme, theme.shadowsTheme);

    return switch (this) {
      plain => AppCardStyle(radius: AppRadius.md, border: colors.borderSide),
      accent => AppCardStyle(
        radius: AppRadius.md,
        border: BorderSide(color: colors.accent, width: AppBorderWidth.medium),
        shadows: shadows.accent,
      ),
    };
  }
}
