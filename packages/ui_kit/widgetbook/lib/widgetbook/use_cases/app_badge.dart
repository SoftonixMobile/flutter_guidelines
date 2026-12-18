import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

@widgetbook.UseCase(name: 'Playground', type: AppBadge)
Widget buildAppBadgePlayground(BuildContext context) {
  final count = context.knobs.int.input(label: 'Count', initialValue: 3);
  final max = context.knobs.int.input(label: 'Max', initialValue: 99);

  return Center(
    child: AppBadge(count: count, max: max),
  );
}

@widgetbook.UseCase(name: 'States', type: AppBadge)
Widget buildAppBadgeStates(BuildContext context) {
  final colors = context.theme.colorsTheme;

  return ShowcasePage(
    children: [
      ShowcaseSection(
        title: 'Counts',
        description:
            'A single digit is a circle; longer counts widen the pill. '
            'Above max it shows "max+".',
        child: ShowcaseWrap(
          children: [
            for (final count in [1, 9, 42, 100])
              ShowcaseTile(
                label: '$count',
                child: AppBadge(count: count),
              ),
          ],
        ),
      ),
      ShowcaseSection(
        title: 'Colors',
        description: 'Primary unless a color is given.',
        child: ShowcaseWrap(
          children: [
            for (final (label, color) in [
              ('primary', colors.primary),
              ('accent', colors.accent),
              ('danger', colors.danger),
            ])
              ShowcaseTile(
                label: label,
                child: AppBadge(count: 5, color: color),
              ),
          ],
        ),
      ),
    ],
  );
}
