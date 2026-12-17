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

  return ShowcaseCenter(
    maxWidth: 360,
    child: AppCard(
      variant: variant,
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
            'an accent border and glow.',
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
          ],
        ),
      ),
    ],
  );
}
