import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/cards/app_card.dart';

class const AppListItem({
  super.key,
  required final String title,
  final String? subtitle,
  final Widget? leading,
  final Widget? trailing = const Icon(AppIcons.chevronRight),
  final VoidCallback? onPressed,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

    return AppCard(
      padding: AppInsets.listItem,
      onPressed: onPressed,
      child: IconTheme.merge(
        data: IconThemeData(
          size: AppIconSize.md,
          color: colors.textSecondary,
        ),
        child: Row(
          spacing: AppSpacing.inline,
          children: [
            ?leading,
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: .ellipsis,
                    style: typography.bodyLg.w500.withColor(
                      colors.textPrimary,
                    ),
                  ),
                  if (subtitle case final subtitle?)
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: typography.bodySm.withColor(colors.textSecondary),
                    ),
                ],
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}
