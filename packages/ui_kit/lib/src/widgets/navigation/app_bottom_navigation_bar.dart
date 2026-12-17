import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/navigation/app_bottom_navigation_bar.types.dart';

class const AppBottomNavigationBar({
  super.key,
  required final List<AppBottomNavigationItem> items,
  required final int currentIndex,
  required final ValueChanged<int> onChanged,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: colors.borderSide),
      ),
      child: BottomNavigationBar(
        type: .fixed,
        elevation: 0,
        backgroundColor: colors.surface,
        selectedItemColor: colors.primary,
        unselectedItemColor: colors.textSecondary,
        selectedLabelStyle: typography.captionLg,
        unselectedLabelStyle: typography.captionLg,
        currentIndex: currentIndex,
        onTap: onChanged,
        items: [
          for (final item in items)
            BottomNavigationBarItem(
              label: item.label,
              icon: Icon(item.icon),
              activeIcon: switch (item.activeIcon) {
                final activeIcon? => Icon(activeIcon),
                null => null,
              },
            ),
        ],
      ),
    );
  }
}
