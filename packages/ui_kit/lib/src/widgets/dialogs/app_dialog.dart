import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/localization/index.dart';
import 'package:ui_kit/src/theme/app_spacing_scale.dart';
import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/buttons/index.dart';
import 'package:ui_kit/src/widgets/dialogs/app_dialog.types.dart';

class const AppDialog({
  super.key,
  required final String title,
  final String? message,
  final IconData? icon,
  final AppDialogType type = .info,
  required final List<AppDialogAction> actions,
  final List<Widget> children = const [],
}) extends StatelessWidget {
  void _handle(BuildContext context, AppDialogAction action) {
    if (action.closesDialog) {
      Navigator.pop(context);
    }

    action.onPressed?.call();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, shadows) = (theme.colorsTheme, theme.shadowsTheme);
    final localizations = AppUiLocalizations.of(context);
    const minWidth = 280.0;
    const maxWidth = 358.0;

    return Dialog(
      backgroundColor: colors.transparent,
      shadowColor: colors.transparent,
      surfaceTintColor: colors.transparent,
      elevation: 0,
      insetPadding: AppInsets.pageHorizontal,
      constraints: const BoxConstraints(
        minWidth: minWidth,
        maxWidth: maxWidth,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surface,
          border: .all(color: colors.border),
          borderRadius: const .all(.circular(AppRadius.md)),
          boxShadow: shadows.lg,
        ),
        child: Padding(
          padding: const .symmetric(
            horizontal: AppSpacingScale.xl,
            vertical: AppSpacingScale.lg,
          ),
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .stretch,
            spacing: AppSpacing.stack,
            children: [
              _DialogHeader(
                title: title,
                message: message,
                icon: icon,
                type: type,
              ),
              ...children,
              Column(
                crossAxisAlignment: .stretch,
                spacing: AppSpacing.group,
                children: [
                  for (final (index, action) in actions.indexed)
                    AppButton(
                      label: action.label ?? localizations.cancel,
                      variant: index == 0
                          ? type.primaryActionVariant
                          : .secondary,
                      size: .lg,
                      onPressed: () => _handle(context, action),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class const _DialogHeader({
  required final String title,
  final String? message,
  final IconData? icon,
  required final AppDialogType type,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

    final isCentered = icon != null;
    final textAlign = isCentered ? TextAlign.center : TextAlign.start;
    final crossAxisAlignment = isCentered
        ? CrossAxisAlignment.center
        : CrossAxisAlignment.stretch;

    return Column(
      crossAxisAlignment: crossAxisAlignment,
      spacing: AppSpacing.group,
      children: [
        if (icon case final icon?) _DialogIcon(icon: icon, type: type),
        Column(
          crossAxisAlignment: crossAxisAlignment,
          spacing: AppSpacing.text,
          children: [
            Text(
              title,
              textAlign: textAlign,
              style: typography.titleSm.withColor(colors.textPrimary),
            ),
            if (message case final message?)
              Text(
                message,
                textAlign: textAlign,
                style: typography.bodySm.withColor(colors.textSecondary),
              ),
          ],
        ),
      ],
    );
  }
}

class const _DialogIcon({
  required final IconData icon,
  required final AppDialogType type,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorsTheme;
    final color = type.color(colors);
    const dimension = 48.0;
    const backgroundAlpha = 0.12;

    return Container(
      width: dimension,
      height: dimension,
      alignment: .center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: backgroundAlpha),
        shape: .circle,
      ),
      child: Icon(icon, size: AppIconSize.lg, color: color),
    );
  }
}
