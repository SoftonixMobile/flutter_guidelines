import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

const _tileWidth = 320.0;

@widgetbook.UseCase(name: 'Playground', type: AppFieldDecorator)
Widget buildAppFieldDecoratorPlayground(BuildContext context) {
  final isFocused = context.knobs.boolean(label: 'Focused');
  final hasError = context.knobs.boolean(label: 'Error');
  final isEnabled = context.knobs.boolean(
    label: 'Enabled',
    initialValue: true,
  );
  final leading = context.iconKnob(label: 'Leading icon', initial: 'flag');
  final trailing = context.iconKnob(
    label: 'Trailing icon',
    initial: 'chevronDown',
  );
  final radius = context.knobs.double.slider(
    label: 'Radius',
    initialValue: AppRadius.sm,
    max: AppRadius.xl,
  );
  final decoration = AppFieldDecoration(
    leading: leading != null ? Icon(leading) : null,
    trailing: trailing != null ? Icon(trailing) : null,
    borderRadius: .all(.circular(radius)),
    isEnabled: isEnabled,
    hasError: hasError,
  );

  return ShowcaseCenter(
    child: AppFieldOuterDecorator(
      decoration: AppFieldOuterDecoration(
        labelText: 'AppFieldDecorator',
        helperText: 'The frame every ui_kit field draws through',
        errorText: hasError ? 'Something is wrong' : null,
      ),
      child: AppFieldDecorator(
        isFocused: isFocused,
        decoration: decoration,
        child: Text(
          'Any content',
          style: decoration.textStyle(context.theme),
        ),
      ),
    ),
  );
}

@widgetbook.UseCase(name: 'States', type: AppFieldDecorator)
Widget buildAppFieldDecoratorStates(BuildContext context) {
  final leading = context.iconKnob(label: 'Leading icon', initial: 'flag');
  final trailing = context.iconKnob(
    label: 'Trailing icon',
    initial: 'chevronDown',
  );
  final theme = context.theme;

  Widget field({
    bool isFocused = false,
    bool hasError = false,
    bool isEnabled = true,
  }) {
    final decoration = AppFieldDecoration(
      leading: leading != null ? Icon(leading) : null,
      trailing: trailing != null ? Icon(trailing) : null,
      isEnabled: isEnabled,
      hasError: hasError,
    );

    return AppFieldDecorator(
      isFocused: isFocused,
      decoration: decoration,
      child: Text('Any content', style: decoration.textStyle(theme)),
    );
  }

  return ShowcasePage(
    children: [
      ShowcaseWrap(
        children: [
          ShowcaseTile(label: 'Default', width: _tileWidth, child: field()),
          ShowcaseTile(
            label: 'Focused',
            width: _tileWidth,
            child: field(isFocused: true),
          ),
          ShowcaseTile(
            label: 'Error',
            width: _tileWidth,
            child: field(hasError: true),
          ),
          ShowcaseTile(
            label: 'Focused error',
            width: _tileWidth,
            child: field(isFocused: true, hasError: true),
          ),
          ShowcaseTile(
            label: 'Disabled',
            width: _tileWidth,
            child: field(isEnabled: false),
          ),
        ],
      ),
    ],
  );
}

@widgetbook.UseCase(name: 'Playground', type: AppFieldOuterDecorator)
Widget buildAppFieldOuterDecoratorPlayground(BuildContext context) {
  final label = context.knobs.stringOrNull(
    label: 'Label',
    initialValue: 'Notifications',
  );
  final helper = context.knobs.stringOrNull(
    label: 'Helper text',
    initialValue: 'Wraps any field, not only inputs',
  );
  final error = context.knobs.stringOrNull(label: 'Error text');
  final isRequired = context.knobs.boolean(label: 'Required');

  return ShowcaseCenter(
    child: AppFieldOuterDecorator(
      decoration: AppFieldOuterDecoration(
        labelText: label,
        helperText: helper,
        errorText: error,
        isRequired: isRequired,
      ),
      child: ValueBuilder(
        initialValue: true,
        builder: (context, value, onChanged) => AppSwitch(
          title: 'Push notifications',
          value: value,
          onChanged: onChanged,
        ),
      ),
    ),
  );
}

@widgetbook.UseCase(name: 'States', type: AppFieldOuterDecorator)
Widget buildAppFieldOuterDecoratorStates(BuildContext context) {
  final label = context.knobs.string(label: 'Label', initialValue: 'Email');
  final helper = context.knobs.string(
    label: 'Helper text',
    initialValue: 'We never share it.',
  );
  final error = context.knobs.string(
    label: 'Error text',
    initialValue: 'Email is invalid',
  );

  Widget field(AppFieldOuterDecoration decoration) {
    return AppFieldOuterDecorator(
      decoration: decoration,
      child: AppTextInput(
        hintText: 'name@example.com',
        decoration: AppFieldDecoration(hasError: decoration.errorText != null),
      ),
    );
  }

  return ShowcasePage(
    children: [
      ShowcaseWrap(
        children: [
          ShowcaseTile(
            label: 'Label',
            width: _tileWidth,
            child: field(AppFieldOuterDecoration(labelText: label)),
          ),
          ShowcaseTile(
            label: 'Required',
            width: _tileWidth,
            child: field(
              AppFieldOuterDecoration(labelText: label, isRequired: true),
            ),
          ),
          ShowcaseTile(
            label: 'Helper text',
            width: _tileWidth,
            child: field(
              AppFieldOuterDecoration(labelText: label, helperText: helper),
            ),
          ),
          ShowcaseTile(
            label: 'Error replaces helper',
            width: _tileWidth,
            child: field(
              AppFieldOuterDecoration(
                labelText: label,
                helperText: helper,
                errorText: error,
              ),
            ),
          ),
          ShowcaseTile(
            label: 'No label',
            width: _tileWidth,
            child: field(AppFieldOuterDecoration(helperText: helper)),
          ),
        ],
      ),
    ],
  );
}
