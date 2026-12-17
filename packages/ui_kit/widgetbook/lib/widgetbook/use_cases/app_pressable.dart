import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

@widgetbook.UseCase(name: 'Playground', type: AppPressable)
Widget buildAppPressablePlayground(BuildContext context) {
  final isEnabled = context.knobs.boolean(
    label: 'Enabled',
    initialValue: true,
  );
  final theme = context.theme;
  final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

  return ValueBuilder(
    initialValue: 0,
    builder: (context, count, onChanged) {
      return ShowcaseCenter(
        maxWidth: 360,
        child: Column(
          crossAxisAlignment: .stretch,
          spacing: AppSpacing.group,
          children: [
            AppPressable(
              semanticLabel: 'Tap card',
              onPressed: isEnabled ? () => onChanged(count + 1) : null,
              decoration: .resolveWith((states) {
                final isPressed = states.contains(WidgetState.pressed);
                final isDisabled = states.contains(WidgetState.disabled);

                return BoxDecoration(
                  color: isPressed ? colors.primarySubtle : colors.surface,
                  border: .all(
                    color: isPressed ? colors.primary : colors.border,
                    width: isPressed
                        ? AppBorderWidth.medium
                        : AppBorderWidth.thin,
                  ),
                  borderRadius: const .all(.circular(AppRadius.md)),
                  boxShadow: isDisabled ? null : theme.shadowsTheme.sm,
                );
              }),
              child: Padding(
                padding: AppInsets.listItem,
                child: Row(
                  spacing: AppSpacing.inline,
                  children: [
                    Icon(AppIcons.flag, color: colors.primary),
                    Expanded(
                      child: Text(
                        'Press me',
                        style: typography.bodyLg.withColor(colors.textPrimary),
                      ),
                    ),
                    Icon(AppIcons.chevronRight, color: colors.textSecondary),
                  ],
                ),
              ),
            ),
            Text(
              'Pressed $count times. The pressed state is held for at least '
              'AppDurations.fast, so a quick tap still shows it.',
              style: typography.bodySm.withColor(colors.textSecondary),
            ),
          ],
        ),
      );
    },
  );
}
