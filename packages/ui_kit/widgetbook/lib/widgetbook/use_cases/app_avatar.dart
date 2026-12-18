import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

AppAvatarSize _sizeKnob(BuildContext context) => context.enumKnob(
  label: 'Size',
  values: AppAvatarSize.values,
);

@widgetbook.UseCase(name: 'Playground', type: AppAvatar)
Widget buildAppAvatarPlayground(BuildContext context) {
  final name = context.knobs.string(label: 'Name', initialValue: 'Jane');
  final size = _sizeKnob(context);
  final isOnline = context.knobs.boolean(label: 'Online');

  return Center(
    child: AppAvatar(name: name, size: size, isOnline: isOnline),
  );
}

@widgetbook.UseCase(name: 'States', type: AppAvatar)
Widget buildAppAvatarStates(BuildContext context) {
  final size = _sizeKnob(context);

  return ShowcasePage(
    children: [
      ShowcaseSection(
        title: 'Initials',
        description:
            'The first letter of the name; "?" for a blank name. '
            'With an image, the image replaces the letter.',
        child: ShowcaseWrap(
          children: [
            for (final name in ['Jane', 'émile', '  '])
              ShowcaseTile(
                label: name.trim().isEmpty ? 'blank' : name,
                child: AppAvatar(name: name, size: size),
              ),
          ],
        ),
      ),
      ShowcaseSection(
        title: 'Status',
        description: 'Online adds a green dot at the bottom end.',
        child: ShowcaseWrap(
          children: [
            for (final isOnline in [false, true])
              ShowcaseTile(
                label: isOnline ? 'online' : 'offline',
                child: AppAvatar(name: 'Jane', size: size, isOnline: isOnline),
              ),
          ],
        ),
      ),
    ],
  );
}
