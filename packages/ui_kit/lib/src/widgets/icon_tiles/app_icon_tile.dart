import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/app_spacing_scale.dart';
import 'package:ui_kit/src/theme/index.dart';

part 'app_icon_tile.style.dart';

class const AppIconTile({
  super.key,
  required final IconData icon,
  final Color? color,
  final AppIconTileSize size = .sm,
  final AppIconTileShape shape = .rounded,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorsTheme;
    final foreground = color ?? colors.primary;
    const tintAlpha = 0.12;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: foreground.withValues(alpha: tintAlpha),
        shape: switch (shape) {
          .rounded => .rectangle,
          .circle => .circle,
        },
        borderRadius: switch (shape) {
          .rounded => .all(.circular(size.radius)),
          .circle => null,
        },
      ),
      child: Padding(
        padding: .all(size.padding),
        child: Icon(icon, size: size.iconSize, color: foreground),
      ),
    );
  }
}
