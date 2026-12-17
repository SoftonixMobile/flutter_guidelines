import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

enum _Color() {
  primary,
  success,
  danger,
  grey,
}

Color _resolve(_Color color, AppColorsTheme colors) {
  return switch (color) {
    .primary => colors.primary,
    .success => colors.success,
    .danger => colors.danger,
    .grey => colors.grey,
  };
}

Color? _colorKnob(BuildContext context) {
  final color = context.knobs.objectOrNull.dropdown<_Color>(
    label: 'Colour (null = primary)',
    options: _Color.values,
    labelBuilder: (color) => color.name,
  );

  return color == null ? null : _resolve(color, context.theme.colorsTheme);
}

@widgetbook.UseCase(name: 'Playground', type: AppCircularProgressIndicator)
Widget buildAppCircularProgressIndicatorPlayground(BuildContext context) {
  final size = context.enumKnob(
    label: 'Size',
    values: AppCircularProgressIndicatorSize.values,
    initial: AppCircularProgressIndicatorSize.md,
  );
  final color = _colorKnob(context);

  return Center(
    child: AppCircularProgressIndicator(size: size, color: color),
  );
}

@widgetbook.UseCase(name: 'States', type: AppCircularProgressIndicator)
Widget buildAppCircularProgressIndicatorStates(BuildContext context) {
  final color = _colorKnob(context);

  return ShowcasePage(
    children: [
      ShowcaseSection(
        title: 'Sizes',
        description: 'Primary unless a colour is given.',
        child: ShowcaseWrap(
          children: [
            for (final size in AppCircularProgressIndicatorSize.values)
              ShowcaseTile(
                label: size.name,
                child: AppCircularProgressIndicator(size: size, color: color),
              ),
          ],
        ),
      ),
    ],
  );
}
