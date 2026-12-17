import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

@widgetbook.UseCase(name: 'Playground', type: AppToast)
Widget buildAppToastPlayground(BuildContext context) {
  final title = context.knobs.string(
    label: 'Title',
    initialValue: 'Changes saved',
  );
  final message = context.knobs.stringOrNull(
    label: 'Message',
    initialValue: 'Your profile is up to date.',
  );
  final type = context.enumKnob(
    label: 'Type',
    values: AppToastType.values,
    initial: AppToastType.success,
  );
  final hasClose = context.knobs.boolean(
    label: 'Close button',
    initialValue: true,
  );
  final seconds = context.knobs.int.slider(
    label: 'Duration (s), when shown',
    initialValue: AppDurations.toast.inSeconds,
    min: 1,
    max: 10,
  );

  return ShowcaseCenter(
    child: Builder(
      builder: (context) => Column(
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.section,
        children: [
          AppToast(
            title: title,
            message: message,
            type: type,
            onClose: hasClose ? () {} : null,
          ),
          Row(
            spacing: AppSpacing.inline,
            children: [
              Expanded(
                child: AppButton.primary(
                  label: 'Show',
                  onPressed: () => context.showToast(
                    title: title,
                    message: message,
                    type: type,
                    duration: Duration(seconds: seconds),
                  ),
                ),
              ),
              Expanded(
                child: AppButton.secondary(
                  label: 'Close all',
                  onPressed: AppToaster.of(context).closeAll,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

@widgetbook.UseCase(name: 'States', type: AppToast)
Widget buildAppToastStates(BuildContext context) {
  final hasMessage = context.knobs.boolean(
    label: 'Message',
    initialValue: true,
  );
  final hasClose = context.knobs.boolean(
    label: 'Close button',
    initialValue: true,
  );

  return ShowcaseCenter(
    child: Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.stack,
      children: [
        for (final type in AppToastType.values)
          ShowcaseTile(
            label: type.name,
            child: AppToast(
              title: switch (type) {
                .info => 'New version available',
                .success => 'Changes saved',
                .error => 'Could not send the message',
              },
              message: hasMessage
                  ? switch (type) {
                      .info => 'Restart the app to update.',
                      .success => 'Your profile is up to date.',
                      .error => 'Check your connection and try again.',
                    }
                  : null,
              type: type,
              onClose: hasClose ? () {} : null,
            ),
          ),
      ],
    ),
  );
}
