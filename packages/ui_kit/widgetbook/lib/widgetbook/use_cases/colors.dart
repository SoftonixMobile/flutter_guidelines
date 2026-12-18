// ignore_for_file: app_lints/avoid_raw_colors

import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

@widgetbook.UseCase(
  name: 'Theme colors',
  type: AppColorsTheme,
  path: '[Foundations]/Theme',
)
Widget buildThemeColors(BuildContext context) {
  final colors = context.theme.colorsTheme;

  return ShowcasePage(
    children: [
      ShowcaseSection(
        title: 'Brand',
        description:
            'context.theme.colorsTheme — switch Light / Dark in the '
            'Theme addon.',
        child: _SwatchGrid({
          'primary': colors.primary,
          'primarySubtle': colors.primarySubtle,
          'onPrimary': colors.onPrimary,
          'accent': colors.accent,
          'accentGlow': colors.accentGlow,
        }),
      ),
      ShowcaseSection(
        title: 'Semantic',
        child: _SwatchGrid({
          'success': colors.success,
          'danger': colors.danger,
        }),
      ),
      ShowcaseSection(
        title: 'Surfaces',
        child: _SwatchGrid({
          'background': colors.background,
          'surface': colors.surface,
          'surfaceMuted': colors.surfaceMuted,
          'grey': colors.grey,
          'border': colors.border,
        }),
      ),
      ShowcaseSection(
        title: 'Text',
        child: _SwatchGrid({
          'textPrimary': colors.textPrimary,
          'textSecondary': colors.textSecondary,
        }),
      ),
      ShowcaseSection(
        title: 'Overlays',
        child: _SwatchGrid({
          'shadow': colors.shadow,
          'scrim': colors.scrim,
          'pressedOverlay': colors.pressedOverlay,
          'transparent': colors.transparent,
          'highlight': colors.highlight,
        }),
      ),
    ],
  );
}

@widgetbook.UseCase(
  name: 'Palette',
  type: AppColors,
  path: '[Foundations]/Tokens',
)
Widget buildPalette(BuildContext context) {
  return const ShowcasePage(
    children: [
      ShowcaseSection(
        title: 'Primary',
        description:
            'Raw palette: only theme factories read it, widgets use '
            'AppColorsTheme.',
        child: _SwatchGrid({
          'primary50': AppColors.primary50,
          'primary100': AppColors.primary100,
          'primary200': AppColors.primary200,
          'primary300': AppColors.primary300,
          'primary400': AppColors.primary400,
          'primary500': AppColors.primary500,
          'primary600': AppColors.primary600,
          'primary700': AppColors.primary700,
          'primary800': AppColors.primary800,
          'primary900': AppColors.primary900,
        }),
      ),
      ShowcaseSection(
        title: 'Accent',
        child: _SwatchGrid({
          'accent50': AppColors.accent50,
          'accent100': AppColors.accent100,
          'accent200': AppColors.accent200,
          'accent300': AppColors.accent300,
          'accent400': AppColors.accent400,
          'accent500': AppColors.accent500,
          'accent600': AppColors.accent600,
          'accent700': AppColors.accent700,
          'accent800': AppColors.accent800,
          'accent900': AppColors.accent900,
        }),
      ),
      ShowcaseSection(
        title: 'Grey',
        child: _SwatchGrid({
          'grey50': AppColors.grey50,
          'grey100': AppColors.grey100,
          'grey200': AppColors.grey200,
          'grey300': AppColors.grey300,
          'grey400': AppColors.grey400,
          'grey500': AppColors.grey500,
          'grey600': AppColors.grey600,
          'grey700': AppColors.grey700,
          'grey800': AppColors.grey800,
          'grey900': AppColors.grey900,
        }),
      ),
      ShowcaseSection(
        title: 'Base & semantic',
        child: _SwatchGrid({
          'white': AppColors.white,
          'black': AppColors.black,
          'success': AppColors.success,
          'danger': AppColors.danger,
          'black10': AppColors.black10,
          'black40': AppColors.black40,
        }),
      ),
    ],
  );
}

class const _SwatchGrid(final Map<String, Color> _colors)
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.stack,
      runSpacing: AppSpacing.stack,
      children: [
        for (final MapEntry(key: name, value: color) in _colors.entries)
          _Swatch(name: name, color: color),
      ],
    );
  }
}

class const _Swatch({
  required final String name,
  required final Color color,
}) extends StatelessWidget {
  static const _width = 112.0;
  static const _height = 64.0;

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorsTheme;
    final hex = color
        .toARGB32()
        .toRadixString(16)
        .toUpperCase()
        .padLeft(8, '0');

    return SizedBox(
      width: _width,
      child: Column(
        crossAxisAlignment: .start,
        spacing: AppSpacing.inlineTight,
        children: [
          Container(
            height: _height,
            decoration: BoxDecoration(
              color: color,
              border: .fromBorderSide(colors.borderSide),
              borderRadius: const .all(.circular(AppRadius.sm)),
            ),
          ),
          ShowcaseCaption(text: name, detail: '#$hex'),
        ],
      ),
    );
  }
}
