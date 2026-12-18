import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

@widgetbook.UseCase(name: 'Playground', type: AppListItem)
Widget buildAppListItemPlayground(BuildContext context) {
  final title = context.knobs.string(
    label: 'Title',
    initialValue: 'Jane Cooper',
  );
  final subtitle = context.knobs.stringOrNull(
    label: 'Subtitle',
    initialValue: 'See you tomorrow!',
  );
  final hasLeading = context.knobs.boolean(
    label: 'Leading avatar',
    initialValue: true,
  );
  final trailing = context.iconKnob(
    label: 'Trailing icon',
    initial: 'chevronRight',
  );
  final isPressable = context.knobs.boolean(
    label: 'Pressable (onPressed)',
    initialValue: true,
  );

  return ShowcaseCenter(
    maxWidth: 360,
    child: AppListItem(
      title: title,
      subtitle: subtitle,
      leading: hasLeading ? AppAvatar(name: title) : null,
      trailing: trailing == null ? null : Icon(trailing),
      onPressed: isPressable ? () {} : null,
    ),
  );
}

@widgetbook.UseCase(name: 'States', type: AppListItem)
Widget buildAppListItemStates(BuildContext context) {
  const width = 320.0;

  return ShowcasePage(
    children: [
      ShowcaseSection(
        title: 'Content',
        description: 'Title and subtitle are one line each, ellipsized.',
        child: ShowcaseWrap(
          children: [
            ShowcaseTile(
              label: 'title',
              width: width,
              child: AppListItem(title: 'Settings', onPressed: () {}),
            ),
            ShowcaseTile(
              label: 'subtitle + leading',
              width: width,
              child: AppListItem(
                title: 'Jane Cooper',
                subtitle: 'See you tomorrow!',
                leading: const AppAvatar(name: 'Jane Cooper'),
                onPressed: () {},
              ),
            ),
            ShowcaseTile(
              label: 'long text',
              width: width,
              child: AppListItem(
                title: 'A title far too long to fit on a single line',
                subtitle: 'And a subtitle that is also much too long to fit',
                leading: const AppAvatar(name: 'Long'),
                onPressed: () {},
              ),
            ),
            const ShowcaseTile(
              label: 'no trailing, static',
              width: width,
              child: AppListItem(title: 'Read only', trailing: null),
            ),
          ],
        ),
      ),
    ],
  );
}
