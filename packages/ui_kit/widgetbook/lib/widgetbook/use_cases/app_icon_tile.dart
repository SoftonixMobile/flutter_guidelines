import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

AppIconTileSize _sizeKnob(BuildContext context) => context.enumKnob(
  label: 'Size',
  values: AppIconTileSize.values,
);

AppIconTileShape _shapeKnob(BuildContext context) => context.enumKnob(
  label: 'Shape',
  values: AppIconTileShape.values,
);

Map<String, Color> _colors(BuildContext context) {
  final colors = context.theme.colorsTheme;

  return {
    'primary': colors.primary,
    'accent': colors.accent,
    'success': colors.success,
    'danger': colors.danger,
  };
}

@widgetbook.UseCase(name: 'Playground', type: AppIconTile)
Widget buildAppIconTilePlayground(BuildContext context) {
  final colors = _colors(context);
  final icon = context.iconKnob(label: 'Icon', initial: 'edit');
  final color = context.knobs.object.dropdown(
    label: 'Color',
    options: colors.keys.toList(),
  );

  return Center(
    child: AppIconTile(
      icon: icon ?? AppIcons.edit,
      color: colors[color],
      size: _sizeKnob(context),
      shape: _shapeKnob(context),
    ),
  );
}

@widgetbook.UseCase(name: 'States', type: AppIconTile)
Widget buildAppIconTileStates(BuildContext context) {
  final shape = _shapeKnob(context);

  return ShowcasePage(
    children: [
      ShowcaseSection(
        title: 'Sizes',
        description:
            'Icon plus padding: sm for a stat, md for a toast, lg for a '
            'dialog.',
        child: ShowcaseWrap(
          children: [
            for (final size in AppIconTileSize.values)
              ShowcaseTile(
                label: '${size.name} (${size.dimension.toInt()})',
                child: AppIconTile(
                  icon: AppIcons.edit,
                  size: size,
                  shape: shape,
                ),
              ),
          ],
        ),
      ),
      ShowcaseSection(
        title: 'Colors',
        description: 'The background is a tint of the icon color.',
        child: ShowcaseWrap(
          children: [
            for (final MapEntry(key: label, value: color) in _colors(
              context,
            ).entries)
              ShowcaseTile(
                label: label,
                child: AppIconTile(
                  icon: AppIcons.edit,
                  color: color,
                  shape: shape,
                ),
              ),
          ],
        ),
      ),
    ],
  );
}
