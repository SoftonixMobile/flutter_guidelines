import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/localization/index.dart';
import 'package:ui_kit/src/theme/app_spacing_scale.dart';
import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/buttons/app_pressable.dart';

part 'app_toast.style.dart';

class const AppToast({
  super.key,
  required final String title,
  final String? message,
  final AppToastType type = .info,
  final VoidCallback? onClose,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography, shadows) = (
      theme.colorsTheme,
      theme.typographyTheme,
      theme.shadowsTheme,
    );

    return Semantics(
      container: true,
      liveRegion: true,
      child: DefaultTextStyle(
        style: typography.bodySm.withColor(colors.textPrimary),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surface,
            border: .all(color: colors.border),
            borderRadius: const .all(.circular(AppRadius.xl)),
            boxShadow: shadows.lg,
          ),
          child: Stack(
            children: [
              Padding(
                padding: const .symmetric(
                  horizontal: AppSpacingScale.xl,
                  vertical: AppSpacingScale.lg,
                ),
                child: Row(
                  crossAxisAlignment: message != null ? .start : .center,
                  spacing: AppSpacingScale.lg,
                  children: [
                    _ToastIcon(type: type),
                    Expanded(
                      child: Padding(
                        padding: .only(
                          top: AppSpacingScale.xxs,
                          right: onClose != null ? AppSpacingScale.xl3 : 0,
                        ),
                        child: Column(
                          mainAxisSize: .min,
                          crossAxisAlignment: .stretch,
                          spacing: AppSpacing.text,
                          children: [
                            Text(
                              title,
                              style: typography.bodySm.w600.withColor(
                                colors.textPrimary,
                              ),
                            ),
                            if (message case final message?)
                              Text(
                                message,
                                style: typography.bodySm.withColor(
                                  colors.textSecondary,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (onClose case final onClose?)
                PositionedDirectional(
                  top: AppSpacingScale.md,
                  end: AppSpacingScale.md,
                  child: _CloseButton(onPressed: onClose),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class const _ToastIcon({
  required final AppToastType type,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorsTheme;
    final color = type.color(colors);
    const dimension = 40.0;

    return Container(
      width: dimension,
      height: dimension,
      alignment: .center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        shape: .circle,
      ),
      child: Icon(
        type.icon,
        size: AppIconSize.md,
        color: color,
      ),
    );
  }
}

class const _CloseButton({
  required final VoidCallback onPressed,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorsTheme;
    final localizations = AppUiLocalizations.of(context);
    const dimension = 36.0;

    return AppPressable(
      semanticLabel: localizations.close,
      decoration: .resolveWith((states) {
        return BoxDecoration(
          color: states.contains(WidgetState.pressed)
              ? colors.surfaceMuted
              : colors.transparent,
          borderRadius: const .all(.circular(AppRadius.pill)),
        );
      }),
      onPressed: onPressed,
      child: SizedBox.square(
        dimension: dimension,
        child: Center(
          child: Icon(
            AppIcons.close,
            size: AppIconSize.md,
            color: colors.textSecondary,
          ),
        ),
      ),
    );
  }
}
