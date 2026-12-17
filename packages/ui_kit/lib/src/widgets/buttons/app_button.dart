import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/app_spacing_scale.dart';
import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/buttons/app_pressable.dart';
import 'package:ui_kit/src/widgets/decorators/glass_surface_painter.dart';
import 'package:ui_kit/src/widgets/progress_indicators/app_circular_progress_indicator.dart';

part 'app_button.style.dart';
part 'app_button.surface.dart';

class AppButton extends StatelessWidget {
  const new({
    super.key,
    required String this.label,
    this.leading,
    this.trailing,
    this.variant = .primary,
    this.surface = .plain,
    this.size = .md,
    this.isLoading = false,
    required this.onPressed,
  }) : semanticLabel = null;

  const new primary({
    super.key,
    required String this.label,
    this.leading,
    this.trailing,
    this.surface = .plain,
    this.size = .md,
    this.isLoading = false,
    required this.onPressed,
  }) : variant = .primary,
       semanticLabel = null;

  const new secondary({
    super.key,
    required String this.label,
    this.leading,
    this.trailing,
    this.surface = .plain,
    this.size = .md,
    this.isLoading = false,
    required this.onPressed,
  }) : variant = .secondary,
       semanticLabel = null;

  const new icon({
    super.key,
    required Widget icon,
    required String this.semanticLabel,
    this.variant = .secondary,
    this.surface = .plain,
    this.size = .md,
    this.isLoading = false,
    required this.onPressed,
  }) : label = null,
       leading = icon,
       trailing = null;

  final String? label;
  final Widget? leading;
  final Widget? trailing;
  final String? semanticLabel;

  final AppButtonVariant variant;
  final AppButtonSurface surface;
  final AppButtonSize size;

  final bool isLoading;

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final isIconOnly = label == null;
    final padding = size.padding(
      isIconOnly: isIconOnly,
      hasLeading: isLoading || leading != null,
      hasTrailing: !isLoading && trailing != null,
    );

    if (surface == .plain) {
      return _PlainSurface(
        semanticLabel: semanticLabel,
        variant: variant,
        size: size,
        isIconOnly: isIconOnly,
        padding: padding,
        isLoading: isLoading,
        onPressed: onPressed,
        builder: (style) {
          return _ButtonContent(
            label: label,
            leading: leading,
            trailing: trailing,
            size: size,
            color: style.text,
            iconColor: style.icon,
            isLoading: isLoading,
          );
        },
      );
    }

    final style = _GlassStyle.resolve(
      theme: theme,
      variant: variant,
      isEnabled: onPressed != null,
    );

    return _GlassSurface(
      semanticLabel: semanticLabel,
      style: style,
      size: size,
      isIconOnly: isIconOnly,
      padding: padding,
      isLoading: isLoading,
      onPressed: onPressed,
      child: _ButtonContent(
        label: label,
        leading: leading,
        trailing: trailing,
        size: size,
        color: style.foreground,
        iconColor: style.foreground,
        isLoading: isLoading,
      ),
    );
  }
}

class const _ButtonContent({
  final String? label,
  final Widget? leading,
  final Widget? trailing,
  required final AppButtonSize size,
  required final Color color,
  required final Color iconColor,
  final bool isLoading = false,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final typography = context.theme.typographyTheme;

    return IconTheme.merge(
      data: IconThemeData(
        color: iconColor,
        size: AppButtonSize.iconSize,
      ),
      child: Row(
        mainAxisSize: .min,
        spacing: AppButtonSize.gap,
        children: [
          if (isLoading)
            AppCircularProgressIndicator(color: iconColor)
          else
            ?leading,
          if (label case final label?)
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: .ellipsis,
                style: size.textStyle(typography, color: color),
              ),
            ),
          if (!isLoading) ?trailing,
        ],
      ),
    );
  }
}
