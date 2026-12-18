import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/presentation/router/index.dart';
import 'package:flutter_guidelines/presentation/widgets/index.dart';

import '../widgets/index.dart';
import 'widgets/index.dart';

export 'pages/index.dart';

@RoutePage()
class const SettingsScreen({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        actions: const [MenuButton()],
      ),
      body: ListView(
        padding: AppInsets.page,
        children: [
          const _Section(
            title: 'Preferences',
            child: Column(
              crossAxisAlignment: .stretch,
              spacing: AppSpacing.stack,
              children: [
                LanguageDropdown(),
                ThemeSwitch(),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.section),
          _Section(
            title: 'Account',
            child: AppButton(
              label: 'Sign out',
              leading: const Icon(AppIcons.logout),
              variant: .destructive,
              size: .lg,
              onPressed: () => unawaited(showSignOutDialog(context)),
            ),
          ),
        ],
      ),
    );
  }
}

class const _Section({
  required final String title,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.group,
      children: [
        Text(
          title,
          style: typography.titleSm.withColor(colors.textPrimary),
        ),
        AppCard(child: child),
      ],
    );
  }
}
