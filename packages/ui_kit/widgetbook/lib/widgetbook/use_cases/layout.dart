import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

/// Size of a block in the spacing roles.
const double _blockWidth = 96;
const double _blockHeight = 24;

/// Height of the box drawn inside each inset.
const double _contentHeight = 40;

@widgetbook.UseCase(
  name: 'Roles',
  type: AppSpacing,
  path: '[Foundations]/Tokens',
)
Widget buildSpacing(BuildContext context) {
  const roles = [
    (
      'section',
      AppSpacing.section,
      Axis.vertical,
      'between sections of a page',
    ),
    (
      'stack',
      AppSpacing.stack,
      Axis.vertical,
      'between sibling blocks: form fields, dialog body',
    ),
    (
      'group',
      AppSpacing.group,
      Axis.vertical,
      'heading → its content, options of a group',
    ),
    (
      'list',
      AppSpacing.list,
      Axis.vertical,
      'between cards in a list or a row',
    ),
    ('inline', AppSpacing.inline, Axis.horizontal, 'avatar or icon ↔ text'),
    (
      'inlineTight',
      AppSpacing.inlineTight,
      Axis.horizontal,
      'pieces in a row: name ↔ time',
    ),
    (
      'text',
      AppSpacing.text,
      Axis.vertical,
      'lines of a text block: title ↔ subtitle',
    ),
    ('hairline', AppSpacing.hairline, Axis.vertical, 'options of a dropdown'),
  ];

  return ShowcasePage(
    children: [
      for (final (name, value, axis, purpose) in roles)
        ShowcaseSection(
          title: name,
          description: '${_px(value)} · $purpose',
          child: Flex(
            direction: axis,
            mainAxisSize: .min,
            crossAxisAlignment: .start,
            spacing: value,
            children: const [_Block(), _Block()],
          ),
        ),
    ],
  );
}

class const _Block() extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorsTheme;

    return Container(
      width: _blockWidth,
      height: _blockHeight,
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: const .all(.circular(AppRadius.xs)),
      ),
    );
  }
}

@widgetbook.UseCase(
  name: 'Insets',
  type: AppInsets,
  path: '[Foundations]/Tokens',
)
Widget buildInsets(BuildContext context) {
  final colors = context.theme.colorsTheme;
  const values = {
    'page': AppInsets.page,
    'pageHorizontal': AppInsets.pageHorizontal,
    'listItem': AppInsets.listItem,
    'card': AppInsets.card,
    'cardCompact': AppInsets.cardCompact,
    'panel': AppInsets.panel,
  };

  return ShowcasePage(
    children: [
      for (final MapEntry(key: name, value: insets) in values.entries)
        ShowcaseSection(
          title: name,
          description: 'h ${_px(insets.left)} · v ${_px(insets.top)}',
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.primarySubtle,
              borderRadius: const .all(.circular(AppRadius.sm)),
            ),
            child: Padding(
              padding: insets,
              child: Container(
                height: _contentHeight,
                decoration: BoxDecoration(
                  color: colors.surface,
                  border: .fromBorderSide(colors.borderSide),
                  borderRadius: const .all(.circular(AppRadius.xs)),
                ),
              ),
            ),
          ),
        ),
    ],
  );
}

@widgetbook.UseCase(
  name: 'Scale',
  type: AppRadius,
  path: '[Foundations]/Tokens',
)
Widget buildRadius(BuildContext context) {
  final colors = context.theme.colorsTheme;
  const values = {
    'none': AppRadius.none,
    'xs': AppRadius.xs,
    'sm': AppRadius.sm,
    'md': AppRadius.md,
    'lg': AppRadius.lg,
    'xl': AppRadius.xl,
    'pill': AppRadius.pill,
  };

  return ShowcasePage(
    children: [
      Wrap(
        spacing: AppSpacing.section,
        runSpacing: AppSpacing.section,
        children: [
          for (final MapEntry(key: name, value: radius) in values.entries)
            Column(
              crossAxisAlignment: .start,
              spacing: AppSpacing.inlineTight,
              children: [
                Container(
                  width: 96,
                  height: 64,
                  decoration: BoxDecoration(
                    color: colors.primarySubtle,
                    border: .all(
                      color: colors.primary,
                      width: AppBorderWidth.medium,
                    ),
                    borderRadius: .all(.circular(radius)),
                  ),
                ),
                ShowcaseCaption(text: name, detail: _px(radius)),
              ],
            ),
        ],
      ),
    ],
  );
}

@widgetbook.UseCase(
  name: 'Scale',
  type: AppBorderWidth,
  path: '[Foundations]/Tokens',
)
Widget buildBorderWidth(BuildContext context) {
  final colors = context.theme.colorsTheme;
  const values = {
    'hairline': AppBorderWidth.hairline,
    'thin': AppBorderWidth.thin,
    'medium': AppBorderWidth.medium,
    'thick': AppBorderWidth.thick,
  };

  return ShowcasePage(
    children: [
      Wrap(
        spacing: AppSpacing.section,
        runSpacing: AppSpacing.section,
        children: [
          for (final MapEntry(key: name, value: width) in values.entries)
            Column(
              crossAxisAlignment: .start,
              spacing: AppSpacing.inlineTight,
              children: [
                Container(
                  width: 96,
                  height: 64,
                  decoration: BoxDecoration(
                    color: colors.surface,
                    border: .all(color: colors.textPrimary, width: width),
                    borderRadius: const .all(.circular(AppRadius.sm)),
                  ),
                ),
                ShowcaseCaption(text: name, detail: _px(width)),
              ],
            ),
        ],
      ),
    ],
  );
}

@widgetbook.UseCase(
  name: 'Scale',
  type: AppIconSize,
  path: '[Foundations]/Tokens',
)
Widget buildIconSize(BuildContext context) {
  const values = {
    'xs': AppIconSize.xs,
    'sm': AppIconSize.sm,
    'md': AppIconSize.md,
    'lg': AppIconSize.lg,
    'xl': AppIconSize.xl,
  };

  return ShowcasePage(
    children: [
      Wrap(
        spacing: AppSpacing.section,
        runSpacing: AppSpacing.section,
        crossAxisAlignment: .end,
        children: [
          for (final MapEntry(key: name, value: size) in values.entries)
            Column(
              spacing: AppSpacing.inlineTight,
              children: [
                Icon(AppIcons.settings, size: size),
                ShowcaseCaption(text: name, detail: _px(size)),
              ],
            ),
        ],
      ),
    ],
  );
}

String _px(double value) =>
    '${value.toStringAsFixed(value % 1 == 0 ? 0 : 1)} px';
