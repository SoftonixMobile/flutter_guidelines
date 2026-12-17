import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/domain/models/index.dart';
import 'package:flutter_guidelines/presentation/utils/index.dart';

class const ChatCard({
  super.key,
  required final Chat chat,
  final VoidCallback? onPressed,
}) extends StatelessWidget {
  static const _maxBadgeCount = 99;

  List<BoxShadow> _shadows(
    AppColorsTheme colors, {
    required bool hasUnread,
    required bool isPressed,
  }) {
    if (isPressed) {
      return [BoxShadow(color: colors.shadow, blurRadius: 2)];
    }

    return [
      BoxShadow(
        color: colors.shadow.withValues(alpha: 0.06),
        offset: const Offset(0, 1),
        blurRadius: 2,
      ),
      BoxShadow(
        color: colors.shadow,
        offset: const Offset(0, 6),
        blurRadius: 16,
        spreadRadius: -4,
      ),
      if (hasUnread)
        BoxShadow(
          color: colors.primary.withValues(alpha: 0.18),
          offset: const Offset(0, 8),
          blurRadius: 20,
          spreadRadius: -6,
        ),
    ];
  }

  String _formatTime(DateTime value) {
    final now = DateTime.now();
    final isToday =
        value.year == now.year &&
        value.month == now.month &&
        value.day == now.day;

    return isToday ? DateFormatters.time(value) : DateFormatters.date(value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);
    final Chat(:name, :lastMessage, :lastMessageAt, :unreadCount, :isOnline) =
        chat;

    final hasUnread = unreadCount > 0;

    return AppPressable(
      onPressed: onPressed,
      semanticLabel: name,
      decoration: .resolveWith((states) {
        final isPressed = states.contains(WidgetState.pressed);

        return BoxDecoration(
          color: isPressed ? colors.surfaceMuted : colors.surface,
          borderRadius: const .all(.circular(AppRadius.lg)),
          border: hasUnread
              ? .all(color: colors.primary.withValues(alpha: 0.24))
              : null,
          boxShadow: _shadows(
            colors,
            hasUnread: hasUnread,
            isPressed: isPressed,
          ),
        );
      }),
      child: Padding(
        padding: const .all(AppSpacing.md),
        child: Row(
          spacing: AppSpacing.md,
          children: [
            _OnlineBadge(
              isOnline: isOnline,
              child: AppAvatar(name: name),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                spacing: AppSpacing.xxs,
                children: [
                  Row(
                    spacing: AppSpacing.sm,
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: typography.bodyLg.w600.withColor(
                            colors.textPrimary,
                          ),
                        ),
                      ),
                      if (lastMessageAt != null)
                        Text(
                          _formatTime(lastMessageAt),
                          style: typography.captionSm.withColor(
                            hasUnread ? colors.primary : colors.textSecondary,
                          ),
                        ),
                    ],
                  ),
                  Row(
                    spacing: AppSpacing.sm,
                    children: [
                      Expanded(
                        child: Text(
                          lastMessage.isEmpty ? 'No messages yet' : lastMessage,
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: hasUnread
                              ? typography.bodySm.w500.withColor(
                                  colors.textPrimary,
                                )
                              : typography.bodySm.withColor(
                                  colors.textSecondary,
                                ),
                        ),
                      ),
                      if (hasUnread) _UnreadBadge(count: unreadCount),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class const _OnlineBadge({
  required final bool isOnline,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorsTheme;

    if (!isOnline) return child;

    return Stack(
      clipBehavior: .none,
      children: [
        child,
        PositionedDirectional(
          end: 0,
          bottom: 0,
          child: Container(
            width: AppSpacing.md,
            height: AppSpacing.md,
            decoration: BoxDecoration(
              color: colors.success,
              shape: .circle,
              border: .all(color: colors.surface, width: AppBorderWidth.thick),
            ),
          ),
        ),
      ],
    );
  }
}

class const _UnreadBadge({required final int count}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);
    final label = count > ChatCard._maxBadgeCount
        ? '${ChatCard._maxBadgeCount}+'
        : '$count';

    return Container(
      constraints: const BoxConstraints(minWidth: AppSpacing.xl),
      padding: const .symmetric(
        horizontal: AppSpacing.xs + AppSpacing.xxs,
        vertical: AppSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: const .all(.circular(AppRadius.pill)),
      ),
      child: Text(
        label,
        textAlign: .center,
        style: typography.captionSm.w600.withColor(colors.onPrimary),
      ),
    );
  }
}
