import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/index.dart';

enum AppCardVariant() {
  plain,

  accent;

  BorderSide borderSide(AppColorsTheme colors) => switch (this) {
    plain => colors.borderSide,
    accent => BorderSide(color: colors.accent, width: AppBorderWidth.medium),
  };

  List<BoxShadow>? shadows(AppShadowsTheme shadows) => switch (this) {
    plain => null,
    accent => shadows.accent,
  };
}
