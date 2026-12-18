import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/domain/models/index.dart';
import 'package:flutter_guidelines/presentation/router/index.dart';

class const RecentPosts({
  super.key,
  required final List<Post> posts,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

    const maxCount = 3;
    final recent = posts.reversed.take(maxCount).toList();

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.list,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Recent posts',
                style: typography.titleSm.withColor(colors.textPrimary),
              ),
            ),
            AppButton.secondary(
              label: 'See all',
              size: .xs,
              onPressed: () => context.navigateTo(
                const MessagesRoute(children: [PostsRoute()]),
              ),
            ),
          ],
        ),
        if (recent.isEmpty)
          Padding(
            padding: const .symmetric(vertical: AppSpacing.section),
            child: Text(
              'No posts yet',
              textAlign: .center,
              style: typography.bodyLg.withColor(colors.textSecondary),
            ),
          ),
        for (final post in recent)
          AppListItem(
            leading: AppAvatar(name: post.name),
            title: post.name,
            subtitle: 'Post #${post.id}',
            onPressed: () => context.pushRoute(PostFormRoute(post: post)),
          ),
      ],
    );
  }
}
