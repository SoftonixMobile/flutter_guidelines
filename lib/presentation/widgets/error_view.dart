import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

class const ErrorView({
  super.key,
  final String? message,
  final VoidCallback? onRetry,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

    return Center(
      child: Padding(
        padding: AppInsets.page,
        child: Column(
          mainAxisSize: .min,
          spacing: AppSpacing.stack,
          children: [
            Icon(
              AppIcons.warningCircle,
              size: AppIconSize.xl,
              color: colors.danger,
            ),
            Text(
              message ?? 'Something went wrong',
              textAlign: .center,
              style: typography.bodyLg.withColor(colors.textSecondary),
            ),
            if (onRetry case final onRetry?)
              AppButton.secondary(
                label: 'Retry',
                onPressed: onRetry,
              ),
          ],
        ),
      ),
    );
  }
}
