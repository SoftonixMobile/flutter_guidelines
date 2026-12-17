import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

@widgetbook.UseCase(
  name: 'Scale',
  type: AppSpacing,
  path: '[Foundations]/Tokens',
)
Widget buildSpacing(BuildContext context) {
  final colors = context.theme.colorsTheme;
  const values = {
    'xxs': AppSpacing.xxs,
    'xs': AppSpacing.xs,
    'sm': AppSpacing.sm,
    'md': AppSpacing.md,
    'mdPlus': AppSpacing.mdPlus,
    'lg': AppSpacing.lg,
    'xl': AppSpacing.xl,
    'xl2': AppSpacing.xl2,
    'xl3': AppSpacing.xl3,
    'xl4': AppSpacing.xl4,
    'xl5': AppSpacing.xl5,
  };

  return ShowcasePage(
    children: [
      for (final MapEntry(key: name, :value) in values.entries)
        Row(
          spacing: AppSpacing.lg,
          children: [
            SizedBox(
              width: 96,
              child: ShowcaseCaption(text: name, detail: _px(value)),
            ),
            Container(
              width: value,
              height: AppSpacing.xl2,
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: const .all(.circular(AppRadius.xs / 2)),
              ),
            ),
          ],
        ),
    ],
  );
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
                height: AppSpacing.xl4,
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
        spacing: AppSpacing.xl2,
        runSpacing: AppSpacing.xl2,
        children: [
          for (final MapEntry(key: name, value: radius) in values.entries)
            Column(
              crossAxisAlignment: .start,
              spacing: AppSpacing.sm,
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
        spacing: AppSpacing.xl2,
        runSpacing: AppSpacing.xl2,
        children: [
          for (final MapEntry(key: name, value: width) in values.entries)
            Column(
              crossAxisAlignment: .start,
              spacing: AppSpacing.sm,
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
        spacing: AppSpacing.xl3,
        runSpacing: AppSpacing.xl2,
        crossAxisAlignment: .end,
        children: [
          for (final MapEntry(key: name, value: size) in values.entries)
            Column(
              spacing: AppSpacing.sm,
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
