import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/presentation/router/index.dart';

import 'menu_button.dart';

class const CustomTabsRouter({
  super.key,
  required final String appBarTitle,
  required final List<String> tabs,
  required final List<PageRouteInfo<dynamic>> routes,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

    const tabHeight = 32.0;
    const trackInset = 4.0;
    const barVerticalInset = 8.0;
    const tabBarPadding = EdgeInsets.all(trackInset);

    final barPadding = AppInsets.pageHorizontal.copyWith(
      top: barVerticalInset,
      bottom: barVerticalInset,
    );

    return AutoTabsRouter(
      routes: routes,
      builder: (context, child) {
        return DefaultTabController(
          length: tabs.length,
          initialIndex: context.tabsRouter.activeIndex,
          child: ExtendedNestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
              SliverAppBar(
                floating: true,
                pinned: true,
                snap: true,
                title: Text(appBarTitle),
                elevation: 0,
                forceElevated: innerBoxIsScrolled,
                actions: const [MenuButton()],
                bottom: PreferredSize(
                  preferredSize: .fromHeight(
                    tabHeight + tabBarPadding.vertical + barPadding.vertical,
                  ),
                  child: Padding(
                    padding: barPadding,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: colors.surfaceMuted,
                        borderRadius: const .all(.circular(AppRadius.pill)),
                      ),
                      child: TabBar(
                        tabs: [
                          for (final tab in tabs)
                            Tab(text: tab, height: tabHeight),
                        ],
                        onTap: context.tabsRouter.setActiveIndex,
                        padding: tabBarPadding,
                        indicatorSize: .tab,
                        indicator: BoxDecoration(
                          color: colors.surface,
                          borderRadius: const .all(.circular(AppRadius.pill)),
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
                    ),
                  ),
                ),
              ),
            ],
            onlyOneScrollInBody: true,
            body: child,
          ),
        );
      },
    );
  }
}
