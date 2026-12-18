import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

class const _Content() extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

    return Column(
      crossAxisAlignment: .start,
      spacing: AppSpacing.text,
      children: [
        Text(
          'Card title',
          style: typography.titleSm.withColor(colors.textPrimary),
        ),
        Text(
          'Any content sits on a bordered surface.',
          style: typography.bodySm.withColor(colors.textSecondary),
        ),
      ],
    );
  }
}

const _radii = <String, double?>{
  'variant': null,
  'sm': AppRadius.sm,
  'md': AppRadius.md,
  'lg': AppRadius.lg,
  'xl': AppRadius.xl,
};

@widgetbook.UseCase(name: 'Playground', type: AppCard)
Widget buildAppCardPlayground(BuildContext context) {
  final variant = context.enumKnob(
    label: 'Variant',
    values: AppCardVariant.values,
  );
  final isPressable = context.knobs.boolean(
    label: 'Pressable (onPressed)',
    initialValue: true,
  );
  final shadows = context.theme.shadowsTheme;
  final radius = context.knobs.object.dropdown<String>(
    label: 'Style: radius',
    options: _radii.keys.toList(),
  );
  final shadow = context.knobs.object.dropdown<String>(
    label: 'Style: shadows',
    options: ['variant', 'none', 'sm', 'md', 'lg'],
  );
  final hasBorder = context.knobs.boolean(
    label: 'Style: border',
    initialValue: true,
  );

  return ShowcaseCenter(
    maxWidth: 360,
    child: AppCard(
      variant: variant,
      style: AppCardStyle(
        radius: _radii[radius],
        border: hasBorder ? null : .none,
        shadows: switch (shadow) {
          'none' => const [],
          'sm' => shadows.sm,
          'md' => shadows.md,
          'lg' => shadows.lg,
          _ => null,
        },
      ),
      onPressed: isPressable ? () {} : null,
      child: const _Content(),
    ),
  );
}

@widgetbook.UseCase(name: 'States', type: AppCard)
Widget buildAppCardStates(BuildContext context) {
  return ShowcasePage(
    children: [
      ShowcaseSection(
        title: 'States',
        description:
            'Pressable when onPressed is given; press it to see the '
            'pressed surface. The accent variant highlights content with '
            'an accent border and glow. A style overrides the radius, '
            'border or shadows on top of its variant.',
        child: ShowcaseWrap(
          children: [
            const ShowcaseTile(
              label: 'static',
              width: 280,
              child: AppCard(child: _Content()),
            ),
            ShowcaseTile(
              label: 'pressable',
              width: 280,
              child: AppCard(onPressed: () {}, child: const _Content()),
            ),
            const ShowcaseTile(
              label: 'accent',
              width: 280,
              child: AppCard(variant: .accent, child: _Content()),
            ),
            ShowcaseTile(
              label: 'accent, pressable',
              width: 280,
              child: AppCard(
                variant: .accent,
                onPressed: () {},
                child: const _Content(),
              ),
            ),
            ShowcaseTile(
              label: 'style: radius lg, no border, shadow md',
              width: 280,
              child: AppCard(
                style: AppCardStyle(
                  radius: AppRadius.lg,
                  border: .none,
                  shadows: context.theme.shadowsTheme.md,
                ),
                onPressed: () {},
                child: const _Content(),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}
