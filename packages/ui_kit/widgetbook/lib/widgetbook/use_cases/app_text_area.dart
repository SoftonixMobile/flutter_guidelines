import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

const _tileWidth = 320.0;

@widgetbook.UseCase(name: 'Playground', type: AppTextArea)
Widget buildAppTextAreaPlayground(BuildContext context) {
  final hint = context.knobs.string(
    label: 'Hint',
    initialValue: 'Write a description…',
  );
  final maxLines = context.knobs.intOrNull.slider(
    label: 'maxLines (null expands to height)',
    min: 1,
    max: 10,
  );
  final height = context.knobs.double.slider(
    label: 'Height',
    initialValue: AppTextArea.defaultHeight,
    min: 64,
    max: 320,
  );
  final hasError = context.knobs.boolean(label: 'Error');
  final isEnabled = context.knobs.boolean(
    label: 'Enabled',
    initialValue: true,
  );

  return ShowcaseCenter(
    child: AppFieldOuterDecorator(
      decoration: AppFieldOuterDecoration(
        labelText: 'Description',
        errorText: hasError ? 'Description is too short' : null,
      ),
      child: AppTextArea(
        hintText: hint,
        maxLines: maxLines,
        decoration: AppFieldDecoration(
          height: maxLines == null ? height : null,
          isEnabled: isEnabled,
          hasError: hasError,
        ),
      ),
    ),
  );
}

@widgetbook.UseCase(name: 'States', type: AppTextArea)
Widget buildAppTextAreaStates(BuildContext context) {
  final hint = context.knobs.string(
    label: 'Hint',
    initialValue: 'Write a description…',
  );
  final text = context.knobs.string(
    label: 'Filled text',
    initialValue: 'A short trip to the mountains.\nThree days, two nights.',
  );

  Widget field({
    String? error,
    bool isFilled = false,
    bool isEnabled = true,
    int? maxLines,
  }) {
    return AppFieldOuterDecorator(
      decoration: AppFieldOuterDecoration(
        labelText: 'Description',
        errorText: error,
      ),
      child: TextControllerBuilder(
        key: ValueKey(isFilled ? text : null),
        text: isFilled ? text : '',
        builder: (context, controller) => AppTextArea(
          controller: controller,
          hintText: hint,
          maxLines: maxLines,
          decoration: AppFieldDecoration(
            isEnabled: isEnabled,
            hasError: error != null,
          ),
        ),
      ),
    );
  }

  return ShowcasePage(
    children: [
      ShowcaseWrap(
        children: [
          ShowcaseTile(label: 'Default', width: _tileWidth, child: field()),
          ShowcaseTile(
            label: 'Filled',
            width: _tileWidth,
            child: field(isFilled: true),
          ),
          ShowcaseTile(
            label: 'Error',
            width: _tileWidth,
            child: field(error: 'Description is too short', isFilled: true),
          ),
          ShowcaseTile(
            label: 'Disabled',
            width: _tileWidth,
            child: field(isEnabled: false),
          ),
          ShowcaseTile(
            label: 'Disabled filled',
            width: _tileWidth,
            child: field(isEnabled: false, isFilled: true),
          ),
          ShowcaseTile(
            label: 'maxLines: 3',
            width: _tileWidth,
            child: field(maxLines: 3, isFilled: true),
          ),
        ],
      ),
    ],
  );
}
