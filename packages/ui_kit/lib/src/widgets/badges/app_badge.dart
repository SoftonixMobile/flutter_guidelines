import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/app_spacing_scale.dart';
import 'package:ui_kit/src/theme/index.dart';

class const AppBadge({
  super.key,
  required final int count,
  final int max = 99,
  final Color? color,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);
    final style = typography.captionSm.w600.withColor(colors.onPrimary);

    const padding = EdgeInsets.symmetric(
      horizontal: AppSpacingScale.xs,
      vertical: AppSpacingScale.xxs,
    );

    final lineHeight = MediaQuery.textScalerOf(
      context,
    ).scale(style.fontSize! * (style.height ?? 1));

    return Container(
      constraints: BoxConstraints(minWidth: lineHeight + padding.vertical),
      padding: padding,
      decoration: ShapeDecoration(
        color: color ?? colors.primary,
        shape: const StadiumBorder(),
      ),
      child: Text(
        count > max ? '$max+' : '$count',
        textAlign: .center,
        style: style,
      ),
    );
  }
}
