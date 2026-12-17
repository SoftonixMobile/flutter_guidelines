import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

@widgetbook.UseCase(
  name: 'All icons',
  type: AppIcons,
  path: '[Foundations]/Tokens',
)
Widget buildIcons(BuildContext context) {
  final theme = context.theme;
  final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

  return ShowcasePage(
    children: [
      ShowcaseSection(
        title: 'AppIcons',
        description:
            'Material icons and custom SVGs (flag) compiled into the '
            'AppCustomIcons font.',
        child: Wrap(
          spacing: AppSpacing.list,
          runSpacing: AppSpacing.list,
          children: [
            for (final MapEntry(key: name, value: icon) in AppIcons.all.entries)
              Container(
                width: 104,
                padding: const .symmetric(vertical: AppSpacing.stack),
                decoration: BoxDecoration(
                  color: colors.surface,
                  border: .fromBorderSide(colors.borderSide),
                  borderRadius: const .all(.circular(AppRadius.md)),
                ),
                child: Column(
                  spacing: AppSpacing.inlineTight,
                  children: [
                    Icon(icon, size: AppIconSize.lg, color: colors.textPrimary),
                    Text(
                      name,
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: typography.captionSm.withColor(
                        colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    ],
  );
}
