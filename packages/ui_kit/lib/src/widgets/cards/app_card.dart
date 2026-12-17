import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/buttons/app_pressable.dart';
import 'package:ui_kit/src/widgets/cards/app_card.types.dart';

class const AppCard({
  super.key,
  final AppCardVariant variant = .plain,
  final EdgeInsetsGeometry padding = const .all(AppSpacing.lg),
  final VoidCallback? onPressed,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, shadows) = (theme.colorsTheme, theme.shadowsTheme);

    BoxDecoration decoration({required bool isPressed}) {
      return BoxDecoration(
        color: isPressed ? colors.surfaceMuted : colors.surface,
        border: .fromBorderSide(variant.borderSide(colors)),
        borderRadius: const .all(.circular(AppRadius.md)),
        boxShadow: variant.shadows(shadows),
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
      decoration: .resolveWith(
        (states) => decoration(isPressed: states.contains(WidgetState.pressed)),
      ),
      child: content,
    );
  }
}
