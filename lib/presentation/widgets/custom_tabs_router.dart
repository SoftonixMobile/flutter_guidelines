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
    const barVerticalInset = 8.0;
    final barPadding = AppInsets.pageHorizontal.copyWith(
      top: barVerticalInset,
      bottom: barVerticalInset,
    );

    return AutoTabsRouter(
      routes: routes,
      builder: (context, child) {
        final tabsRouter = context.tabsRouter;
        final tabBar = AppTabBar(
          tabs: tabs,
          currentIndex: tabsRouter.activeIndex,
          onChanged: tabsRouter.setActiveIndex,
        );

        return ExtendedNestedScrollView(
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
                  tabBar.preferredSize.height + barPadding.vertical,
                ),
                child: Padding(padding: barPadding, child: tabBar),
              ),
            ),
          ],
          onlyOneScrollInBody: true,
          body: child,
        );
      },
    );
  }
}
