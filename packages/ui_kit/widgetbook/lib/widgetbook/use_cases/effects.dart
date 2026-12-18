import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

@widgetbook.UseCase(
  name: 'Elevations',
  type: AppShadowsTheme,
  path: '[Foundations]/Theme',
)
Widget buildShadows(BuildContext context) {
  final theme = context.theme;
  final (colors, shadows) = (theme.colorsTheme, theme.shadowsTheme);
  final values = {
    'sm': shadows.sm,
    'md': shadows.md,
    'lg': shadows.lg,
    'glass': shadows.glass,
    'accent': shadows.accent,
  };

  return ShowcasePage(
    children: [
      Wrap(
        spacing: AppSpacing.section,
        runSpacing: AppSpacing.section,
        children: [
          for (final MapEntry(key: name, value: shadow) in values.entries)
            Column(
              crossAxisAlignment: .start,
              spacing: AppSpacing.group,
              children: [
                Container(
                  width: 128,
                  height: 88,
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: const .all(.circular(AppRadius.md)),
                    boxShadow: shadow,
                  ),
                ),
                ShowcaseCaption(text: name, detail: 'shadowsTheme.$name'),
              ],
            ),
        ],
      ),
    ],
  );
}

@widgetbook.UseCase(
  name: 'Glass',
  type: AppGradientsTheme,
  path: '[Foundations]/Theme',
)
Widget buildGradients(BuildContext context) {
  final theme = context.theme;
  final (colors, gradients) = (theme.colorsTheme, theme.gradientsTheme);

  return ShowcasePage(
    children: [
      ShowcaseSection(
        title: 'glassShade',
        description: 'Top-down tint over glass surfaces.',
        child: Container(
          height: 96,
          decoration: BoxDecoration(
            color: colors.surface,
            gradient: gradients.glassShade,
            border: .fromBorderSide(colors.borderSide),
            borderRadius: const .all(.circular(AppRadius.lg)),
          ),
        ),
      ),
      ShowcaseSection(
        title: 'glassHighlightStroke',
        description:
            'Sweep gradient for the glass rim, drawn here on the '
            'primary color.',
        child: Container(
          height: 96,
          padding: const .all(AppBorderWidth.thick),
          decoration: BoxDecoration(
            gradient: gradients.glassHighlightStroke,
            borderRadius: const .all(.circular(AppRadius.lg)),
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: const .all(
                .circular(AppRadius.lg - AppBorderWidth.thick),
              ),
            ),
          ),
        ),
      ),
    ],
  );
}
