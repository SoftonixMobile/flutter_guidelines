import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

const _tileWidth = 400.0;

const Map<AppDialogType, IconData> _icons = {
  AppDialogType.info: AppIcons.info,
  AppDialogType.success: AppIcons.checkCircle,
  AppDialogType.destructive: AppIcons.warningCircle,
};

typedef _DialogKnobs = ({
  String title,
  String? message,
  IconData? icon,
  AppDialogType type,
  int actionCount,
  bool hasChildren,
});

_DialogKnobs _knobs(BuildContext context) {
  return (
    title: context.knobs.string(
      label: 'Title',
      initialValue: 'Delete this post?',
    ),
    message: context.knobs.stringOrNull(
      label: 'Message',
      initialValue: 'It disappears for everyone. You cannot undo this.',
    ),
    icon: context.iconKnob(
      label: 'Icon (centers the header)',
      initial: 'warningCircle',
    ),
    type: context.enumKnob(
      label: 'Type',
      values: AppDialogType.values,
      initial: .destructive,
    ),
    actionCount: context.knobs.int.slider(
      label: 'Actions',
      initialValue: 2,
      min: 1,
      max: 3,
    ),
    hasChildren: context.knobs.boolean(label: 'Children (checkbox)'),
  );
}

@widgetbook.UseCase(name: 'Playground', type: AppDialog)
Widget buildAppDialogPlayground(BuildContext context) {
  final knobs = _knobs(context);
  final colors = context.theme.colorsTheme;

  return Column(
    crossAxisAlignment: .stretch,
    children: [
      Padding(
        padding: AppInsets.page,
        child: Builder(
          builder: (context) => Align(
            alignment: .centerLeft,
            child: AppButton.primary(
              label: 'Open as dialog',
              onPressed: () => unawaited(_open(context, knobs)),
            ),
          ),
        ),
      ),
      // Actions in the preview do not close anything: there is no route to
      // pop.
      Expanded(
        child: ColoredBox(
          color: colors.scrim,
          child: Center(
            child: SingleChildScrollView(
              child: _dialog(knobs, isPreview: true),
            ),
          ),
        ),
      ),
    ],
  );
}

@widgetbook.UseCase(name: 'States', type: AppDialog)
Widget buildAppDialogStates(BuildContext context) {
  final hasMessage = context.knobs.boolean(
    label: 'Message',
    initialValue: true,
  );
  final actionCount = context.knobs.int.slider(
    label: 'Actions',
    initialValue: 2,
    min: 1,
    max: 3,
  );

  _DialogKnobs knobs(AppDialogType type, {required bool hasIcon}) {
    return (
      title: switch (type) {
        .info => 'Update available',
        .success => 'Post published',
        .destructive => 'Delete this post?',
      },
      message: hasMessage
          ? switch (type) {
              .info => 'Restart the app to get the new version.',
              .success => 'Everyone can see it now.',
              .destructive =>
                'It disappears for everyone. You cannot undo this.',
            }
          : null,
      icon: hasIcon ? _icons[type] : null,
      type: type,
      actionCount: actionCount,
      hasChildren: false,
    );
  }

  // On the page background, not the scrim, so the captions stay readable.
  return ShowcasePage(
    children: [
      for (final hasIcon in [true, false])
        ShowcaseWrap(
          children: [
            for (final type in AppDialogType.values)
              ShowcaseTile(
                label: '${type.name}${hasIcon ? ' · icon' : ''}',
                width: _tileWidth,
                child: _dialog(
                  knobs(type, hasIcon: hasIcon),
                  isPreview: true,
                ),
              ),
          ],
        ),
    ],
  );
}

/// On the use case's own navigator: Widgetbook's root navigator sits outside
/// the theme and locale addons.
Future<void> _open(BuildContext context, _DialogKnobs knobs) {
  return showAppDialog<void>(
    context: context,
    routeName: 'ShowcaseDialog',
    useRootNavigator: false,
    builder: (context) => _dialog(knobs, isPreview: false),
  );
}

Widget _dialog(_DialogKnobs knobs, {required bool isPreview}) {
  final labels = ['Delete', 'Archive instead'];

  return AppDialog(
    title: knobs.title,
    message: knobs.message,
    icon: knobs.icon,
    type: knobs.type,
    actions: [
      for (var i = 0; i < knobs.actionCount - 1; i++)
        if (isPreview)
          AppDialogAction.submit(label: labels[i], onPressed: () {})
        else
          AppDialogAction(label: labels[i]),
      if (isPreview)
        AppDialogAction.submit(label: 'Cancel', onPressed: () {})
      else
        const AppDialogAction.cancel(),
    ],
    children: [
      if (knobs.hasChildren)
        ValueBuilder(
          initialValue: false,
          builder: (context, value, onChanged) => AppCheckbox(
            title: 'Do not ask again',
            value: value,
            onChanged: onChanged,
          ),
        ),
    ],
  );
}
