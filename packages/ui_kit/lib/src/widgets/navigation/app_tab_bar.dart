import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/app_spacing_scale.dart';
import 'package:ui_kit/src/theme/index.dart';

class const AppTabBar({
  super.key,
  required final List<String> tabs,
  required final int currentIndex,
  required final ValueChanged<int> onChanged,
}) extends StatefulWidget implements PreferredSizeWidget {
  static const _tabHeight = 32.0;
  static const _trackPadding = EdgeInsets.all(AppSpacingScale.xs);

  @override
  Size get preferredSize =>
      const .fromHeight(_tabHeight + AppSpacingScale.xs * 2);

  @override
  State<AppTabBar> createState() => _AppTabBarState();
}

class _AppTabBarState()
    extends State<AppTabBar>
    with SingleTickerProviderStateMixin {
  late TabController _controller = _createController();

  TabController _createController() => TabController(
    length: widget.tabs.length,
    initialIndex: widget.currentIndex,
    vsync: this,
  );

  @override
  void didUpdateWidget(AppTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.tabs.length != oldWidget.tabs.length) {
      _controller.dispose();
      _controller = _createController();
    } else if (widget.currentIndex != _controller.index) {
      _controller.animateTo(widget.currentIndex);
    }
  }

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);
    const pill = BorderRadius.all(.circular(AppRadius.pill));

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceMuted,
        borderRadius: pill,
      ),
      child: TabBar(
        controller: _controller,
        tabs: [
          for (final tab in widget.tabs)
            Tab(text: tab, height: AppTabBar._tabHeight),
        ],
        onTap: widget.onChanged,
        padding: AppTabBar._trackPadding,
        indicatorSize: .tab,
        indicator: BoxDecoration(
          color: colors.surface,
          borderRadius: pill,
          boxShadow: theme.shadowsTheme.sm,
        ),
        labelColor: colors.textPrimary,
        unselectedLabelColor: colors.textSecondary,
        labelStyle: typography.bodySm.w600,
        unselectedLabelStyle: typography.bodySm,
        dividerColor: colors.transparent,
        overlayColor: .all(colors.transparent),
        splashFactory: NoSplash.splashFactory,
      ),
    );
  }
}
