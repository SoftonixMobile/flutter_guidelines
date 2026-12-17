import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/core/index.dart';
import 'package:flutter_guidelines/presentation/blocs/index.dart';
import 'package:flutter_guidelines/presentation/theme/index.dart';

import '../widgets/index.dart';
import 'drawer_bloc.dart';

class const AppDrawer({super.key}) extends StatelessWidget {
  static const _widthFactor = 0.75;

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorsTheme;
    final screenWidth = MediaQuery.sizeOf(context).width;

    return BlocProvider(
      create: (context) => getIt<DrawerBloc>()..lazyLoad(),
      child: Drawer(
        width: screenWidth * _widthFactor,
        backgroundColor: colors.surface,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              const _Header(),
              const Divider(height: AppSpacing.none),
              const Expanded(child: _RecentPosts()),
              const Divider(height: AppSpacing.none),
              Padding(
                padding: const .all(AppSpacing.lg),
                child: AppButton.secondary(
                  label: 'Sign out',
                  leading: const Icon(AppIcons.logout),
                  onPressed: () => unawaited(showSignOutDialog(context)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class const _Header() extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);
    final userName = context.select<UserBloc, String>(
      (bloc) => bloc.state.data.userName,
    );

    return Padding(
      padding: const .all(AppSpacing.xl2),
      child: Row(
        spacing: AppSpacing.md,
        children: [
          AppAvatar(
            name: userName,
            image: Assets.images.logoShort.provider(),
            size: .lg,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  userName,
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: typography.titleSm.withColor(colors.textPrimary),
                ),
                Text(
                  'Signed in',
                  style: typography.bodySm.withColor(colors.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class const _RecentPosts() extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

    return BlocBuilder<DrawerBloc, DrawerState>(
      builder: (context, state) {
        return ListView(
          padding: const .symmetric(vertical: AppSpacing.lg),
          children: [
            Padding(
              padding: AppInsets.pageHorizontal,
              child: Text(
                'Recent posts',
                style: typography.captionLg.withColor(colors.textSecondary),
              ),
            ),
            if (state.status.isLoading && state.data.isEmpty)
              const Padding(
                padding: .all(AppSpacing.lg),
                child: Center(child: AppCircularProgressIndicator()),
              ),
            for (final post in state.data)
              Padding(
                padding: AppInsets.listItem,
                child: Text(
                  post.name,
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: typography.bodyLg.withColor(colors.textPrimary),
                ),
              ),
          ],
        );
      },
    );
  }
}
