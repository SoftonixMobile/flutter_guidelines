import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/buttons/app_pressable.dart';

class const AppCard({
  super.key,
  final EdgeInsetsGeometry padding = const .all(AppSpacing.lg),
  final VoidCallback? onPressed,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorsTheme;

    BoxDecoration decoration({required bool isPressed}) {
      return BoxDecoration(
        color: isPressed ? colors.surfaceMuted : colors.surface,
        border: .fromBorderSide(colors.borderSide),
        borderRadius: const .all(.circular(AppRadius.md)),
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
