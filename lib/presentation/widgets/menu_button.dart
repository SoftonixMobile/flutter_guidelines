import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/presentation/utils/index.dart';

class const MenuButton({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .only(right: AppSpacing.lg),
      child: AppButton.icon(
        icon: const Icon(AppIcons.menu),
        semanticLabel: 'Menu',
        size: .sm,
        onPressed: () => RootScaffold.openEndDrawer(context),
      ),
    );
  }
}
