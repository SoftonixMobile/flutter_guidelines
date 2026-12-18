import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/buttons/app_pressable.dart';
import 'package:ui_kit/src/widgets/cards/app_card.style.dart';

class const AppCard({
  super.key,
  final AppCardVariant variant = .plain,
  final AppCardStyle? style,
  final EdgeInsetsGeometry padding = AppInsets.card,
  final String? semanticLabel,
  final VoidCallback? onPressed,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colors = theme.colorsTheme;
    final AppCardStyle(:radius, :border, :shadows, :pressedShadows) = variant
        .style(theme)
        .merge(style);

    BoxDecoration decoration({required bool isPressed}) {
      return BoxDecoration(
        color: isPressed ? colors.surfaceMuted : colors.surface,
        border: .fromBorderSide(border ?? .none),
        borderRadius: .all(.circular(radius ?? AppRadius.md)),
        boxShadow: isPressed ? pressedShadows ?? shadows : shadows,
      );
    }

    final content = Padding(padding: padding, child: child);

    if (onPressed == null) {
      return DecoratedBox(
        decoration: decoration(isPressed: false),
        child: content,
      );
    }

    return AppPressable(
      onPressed: onPressed,
      semanticLabel: semanticLabel,
      decoration: .resolveWith(
        (states) => decoration(isPressed: states.contains(WidgetState.pressed)),
      ),
      child: content,
    );
  }
}
