import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/domain/models/index.dart';

class const PostCard({
  super.key,
  required final Post post,
  final VoidCallback? onPressed,
}) extends StatelessWidget {
  static const _descriptionMaxLines = 3;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);
    final Post(:name, :description, :isExclusive) = post;

    return AppCard(
      variant: isExclusive ? .accent : .plain,
      onPressed: onPressed,
      child: Column(
        crossAxisAlignment: .start,
        spacing: AppSpacing.xs,
        children: [
          Text(
            name,
            maxLines: 1,
            overflow: .ellipsis,
            style: typography.bodyLg.w500.withColor(colors.textPrimary),
          ),
          if (description.isNotEmpty)
            Text(
              description,
              maxLines: _descriptionMaxLines,
              overflow: .ellipsis,
              style: typography.bodySm.withColor(colors.textSecondary),
            ),
        ],
      ),
    );
  }
}
