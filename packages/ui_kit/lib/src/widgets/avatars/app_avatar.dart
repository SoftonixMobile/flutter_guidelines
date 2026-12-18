import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/index.dart';

part 'app_avatar.style.dart';

class const AppAvatar({
  super.key,
  required final String name,
  final ImageProvider? image,
  final AppAvatarSize size = .md,
  final bool isOnline = false,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

    final trimmed = name.trim();
    final initial = trimmed.isEmpty ? '?' : trimmed[0].toUpperCase();

    final avatar = Semantics(
      label: name,
      image: image != null,
      excludeSemantics: true,
      child: CircleAvatar(
        radius: size.dimension / 2,
        backgroundColor: colors.primarySubtle,
        backgroundImage: image,
        child: image == null
            ? Text(initial, style: typography.titleSm.withColor(colors.primary))
            : null,
      ),
    );

    if (!isOnline) return avatar;

    return Stack(
      clipBehavior: .none,
      children: [
        avatar,
        PositionedDirectional(
          end: 0,
          bottom: 0,
          child: Container(
            width: size.statusDimension,
            height: size.statusDimension,
            decoration: BoxDecoration(
              color: colors.success,
              shape: .circle,
              border: .all(color: colors.surface, width: AppBorderWidth.thick),
            ),
          ),
        ),
      ],
    );
  }
}
