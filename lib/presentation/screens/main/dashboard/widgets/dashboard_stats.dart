import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/presentation/router/index.dart';

class const DashboardStats({
  super.key,
  required final int postCount,
  required final int? chatCount,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.list,
      children: [
        Expanded(
          child: _StatCard(
            icon: AppIcons.edit,
            value: postCount,
            label: 'Posts',
            onPressed: () => context.navigateTo(
              const MessagesRoute(children: [PostsRoute()]),
            ),
          ),
        ),
        Expanded(
          child: _StatCard(
            icon: AppIcons.message,
            value: chatCount,
            label: 'Chats',
            onPressed: () => context.navigateTo(
              const MessagesRoute(children: [ChatsRoute()]),
            ),
          ),
        ),
      ],
    );
  }
}

class const _StatCard({
  required final IconData icon,
  required final int? value,
  required final String label,
  required final VoidCallback onPressed,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);
    const iconBoxDimension = 36.0;

    return AppCard(
      onPressed: onPressed,
      child: Column(
        crossAxisAlignment: .start,
        spacing: AppSpacing.group,
        children: [
          Container(
            width: iconBoxDimension,
            height: iconBoxDimension,
            alignment: .center,
            decoration: BoxDecoration(
              color: colors.primarySubtle,
              borderRadius: const .all(.circular(AppRadius.sm)),
            ),
            child: Icon(icon, size: AppIconSize.md, color: colors.primary),
          ),
          Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                value?.toString() ?? '—',
                style: typography.displaySm.withColor(colors.textPrimary),
              ),
              Text(
                label,
                style: typography.bodySm.withColor(colors.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
