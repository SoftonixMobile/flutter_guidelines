import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/buttons/app_pressable.dart';
import 'package:ui_kit/src/widgets/dropdowns/app_dropdown.types.dart';

class const DropdownListItem<T>({
  super.key,
  required final AppDropdownItem<T> item,
  required final bool isSelected,
  required final VoidCallback? onPressed,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);
    final isEnabled = onPressed != null;

    return Semantics(
      selected: isSelected,
      child: AppPressable(
        onPressed: onPressed,
        decoration: .resolveWith((states) {
          final color = switch ((
            isSelected,
            states.contains(WidgetState.pressed),
          )) {
            (true, _) => colors.primarySubtle,
            (false, true) => colors.grey100,
            (false, false) => colors.transparent,
          };

          return BoxDecoration(
            color: color,
            borderRadius: const .all(.circular(AppRadius.sm)),
          );
        }),
        child: Padding(
          padding: const .all(AppSpacing.md),
          child: IconTheme.merge(
            data: IconThemeData(
              size: AppIconSize.md,
              color: isEnabled ? colors.textSecondary : colors.border,
            ),
            child: Row(
              spacing: AppSpacing.sm,
              children: [
                ?item.leading,
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      text: item.label,
                      children: [
                        if (item.supportingText case final supportingText?)
                          TextSpan(
                            text: '  $supportingText',
                            style: TextStyle(
                              color: isEnabled
                                  ? colors.textSecondary
                                  : colors.border,
                            ),
                          ),
                      ],
                    ),
                    maxLines: 2,
                    overflow: .ellipsis,
                    style: typography.bodyLg.withColor(
                      isEnabled ? colors.textPrimary : colors.grey,
                    ),
                  ),
                ),
                if (isSelected)
                  Icon(
                    AppIcons.check,
                    color: isEnabled ? colors.primary : colors.grey,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
