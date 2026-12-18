import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/index.dart';

class const SelectionControlStyle({
  required final Color fill,
  required final Color border,
  required final Color glyph,
}) {
  factory resolve({
    required ThemeData theme,
    required bool isEnabled,
    required bool isSelected,
  }) {
    final colors = theme.colorsTheme;

    return switch ((isEnabled, isSelected)) {
      (false, _) => SelectionControlStyle(
        fill: colors.surfaceMuted,
        border: colors.border,
        glyph: colors.grey,
      ),
      (true, true) => SelectionControlStyle(
        fill: colors.primary,
        border: colors.primary,
        glyph: colors.onPrimary,
      ),
      (true, false) => SelectionControlStyle(
        fill: colors.surface,
        border: colors.border,
        glyph: colors.transparent,
      ),
    };
  }

  static const double size = 20;
}
