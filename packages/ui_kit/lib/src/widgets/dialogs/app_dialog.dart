import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/localization/index.dart';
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
  static const _minWidth = 280.0;
  static const _maxWidth = 358.0;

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

    return Dialog(
      backgroundColor: colors.transparent,
      shadowColor: colors.transparent,
      surfaceTintColor: colors.transparent,
      elevation: 0,
      insetPadding: AppInsets.pageHorizontal,
      constraints: const BoxConstraints(
        minWidth: _minWidth,
        maxWidth: _maxWidth,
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
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.lg,
          ),
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .stretch,
            spacing: AppSpacing.lg,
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
                spacing: AppSpacing.md,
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
      spacing: AppSpacing.md,
      children: [
        if (icon case final icon?) _DialogIcon(icon: icon, type: type),
        Column(
          crossAxisAlignment: crossAxisAlignment,
          spacing: AppSpacing.xs,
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
  static const _dimension = 48.0;
  static const _backgroundAlpha = 0.12;

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorsTheme;
    final color = type.color(colors);

    return Container(
      width: _dimension,
      height: _dimension,
      alignment: .center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: _backgroundAlpha),
        shape: .circle,
      ),
      child: Icon(icon, size: AppIconSize.lg, color: color),
    );
  }
}
