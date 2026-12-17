import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/decorators/app_field_types.dart';

class const AppFieldDecorator({
  super.key,
  required final AppFieldDecoration decoration,
  final bool isFocused = false,
  final bool isMultiline = false,
  final bool expands = false,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorsTheme;
    final AppFieldDecoration(:isEnabled, :hasError) = decoration;
    final height = decoration.height ?? AppFieldDecoration.defaultHeight;

    final (borderColor, borderWidth) = switch ((
      isEnabled,
      hasError,
      isFocused,
    )) {
      (false, _, _) => (colors.border, AppBorderWidth.thin),
      (true, true, true) => (colors.danger, AppBorderWidth.medium),
      (true, true, false) => (colors.danger, AppBorderWidth.thin),
      (true, false, true) => (colors.primary, AppBorderWidth.medium),
      (true, false, false) => (colors.border, AppBorderWidth.thin),
    };
    final iconTheme = IconThemeData(
      color: isEnabled ? colors.textSecondary : colors.border,
      size: AppIconSize.md,
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        color: isEnabled ? colors.surface : colors.surfaceMuted,
        borderRadius:
            decoration.borderRadius ?? AppFieldDecoration.defaultBorderRadius,
        border: .all(
          color: borderColor,
          width: borderWidth,
        ),
      ),
      child: ConstrainedBox(
        constraints: expands
            ? .tightFor(height: height)
            : .new(minHeight: height),
        child: Padding(
          padding: decoration.padding,
          child: Row(
            crossAxisAlignment: isMultiline || expands ? .start : .center,
            spacing: AppSpacing.inlineTight,
            children: [
              if (decoration.leading case final leading?)
                IconTheme.merge(data: iconTheme, child: leading),
              Expanded(
                child: expands
                    ? SizedBox(height: .infinity, child: child)
                    : child,
              ),
              if (decoration.trailing case final trailing?)
                IconTheme.merge(data: iconTheme, child: trailing),
            ],
          ),
        ),
      ),
    );
  }
}
