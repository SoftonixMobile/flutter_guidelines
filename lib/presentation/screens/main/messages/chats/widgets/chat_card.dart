import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/domain/models/index.dart';
import 'package:flutter_guidelines/presentation/utils/index.dart';

class const ChatCard({
  super.key,
  required final Chat chat,
  final VoidCallback? onPressed,
}) extends StatelessWidget {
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
        padding: AppInsets.cardCompact,
        child: Row(
          spacing: AppSpacing.inline,
          children: [
            AppAvatar(name: name, isOnline: isOnline),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                spacing: AppSpacing.text,
                children: [
                  Row(
                    spacing: AppSpacing.inlineTight,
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
                    spacing: AppSpacing.inlineTight,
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
                      if (hasUnread) AppBadge(count: unreadCount),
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
