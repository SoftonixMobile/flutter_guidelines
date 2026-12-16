import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/index.dart';

class const SelectionControlTile({
  super.key,
  final String? title,
  final String? subtitle,
  required final VoidCallback? onTap,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: .opaque,
      onTap: onTap,
      child: switch (title) {
        final title? => _LabeledControl(
          title: title,
          subtitle: subtitle,
          isEnabled: onTap != null,
          child: child,
        ),
        null => child,
      },
    );
  }
}

class const _LabeledControl({
  required final String title,
  final String? subtitle,
  required final bool isEnabled,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);
    final titleStyle = typography.bodyLg.w500.withColor(
      isEnabled ? colors.textPrimary : colors.grey,
    );

    final titleLineHeight =
        MediaQuery.textScalerOf(context).scale(
          titleStyle.fontSize ?? kDefaultFontSize,
        ) *
        (titleStyle.height ?? 1);

    return Row(
      spacing: AppSpacing.md,
      crossAxisAlignment: .start,
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(minHeight: titleLineHeight),
          child: Center(widthFactor: 1, heightFactor: 1, child: child),
        ),
        Expanded(
          child: Column(
            spacing: AppSpacing.xxs,
            crossAxisAlignment: .start,
            children: [
              Text(
                title,
                style: titleStyle,
              ),
              if (subtitle case final subtitle?)
                Text(
                  subtitle,
                  style: typography.bodySm.withColor(
                    isEnabled ? colors.textSecondary : colors.border,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
