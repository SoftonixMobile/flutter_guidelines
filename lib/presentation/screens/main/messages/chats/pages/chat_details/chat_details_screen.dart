import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/domain/models/index.dart';
import 'package:flutter_guidelines/presentation/router/index.dart';

@RoutePage()
class const ChatDetailsScreen({super.key, required final Chat chat})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

    return Scaffold(
      appBar: AppBar(
        title: Text(chat.name),
      ),
      body: Center(
        child: Padding(
          padding: AppInsets.page,
          child: Column(
            mainAxisSize: .min,
            spacing: AppSpacing.group,
            children: [
              AppAvatar(name: chat.name),
              Text(
                chat.name,
                style: typography.titleLg.withColor(colors.textPrimary),
              ),
              Text(
                'No messages yet',
                style: typography.bodyLg.withColor(colors.textSecondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
