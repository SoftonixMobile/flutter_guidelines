import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/presentation/router/index.dart';

import 'drawer/app_drawer.dart';

@RoutePage()
class const MainScreen({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AutoTabsScaffold(
      endDrawer: const AppDrawer(),
      routes: const [
        DashboardRoute(),
        MessagesRoute(),
        SettingsRoute(),
      ],
      bottomNavigationBuilder: (_, tabsRouter) {
        return AppBottomNavigationBar(
          currentIndex: tabsRouter.activeIndex,
          onChanged: tabsRouter.setActiveIndex,
          items: const [
            AppBottomNavigationItem(
              icon: AppIcons.dashboard,
              label: 'Dashboard',
            ),
            AppBottomNavigationItem(
              icon: AppIcons.message,
              label: 'Messages',
            ),
            AppBottomNavigationItem(
              icon: AppIcons.settings,
              label: 'Settings',
            ),
          ],
        );
      },
    );
  }
}
