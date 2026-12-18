import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

const _tileWidth = 320.0;

@widgetbook.UseCase(name: 'Playground', type: AppTextInput)
Widget buildAppTextInputPlayground(BuildContext context) {
  final label = context.knobs.stringOrNull(
    label: 'Label',
    initialValue: 'Email',
  );
  final hint = context.knobs.stringOrNull(
    label: 'Hint',
    initialValue: 'name@example.com',
  );
  final helper = context.knobs.stringOrNull(
    label: 'Helper text',
    initialValue: 'We never share it.',
  );
  final error = context.knobs.stringOrNull(label: 'Error text');
  final isRequired = context.knobs.boolean(label: 'Required');
  final mask = context.knobs.objectOrNull.dropdown<TextInputMask>(
    label: 'Mask',
    options: TextInputMask.values,
    labelBuilder: (mask) => mask.name,
  );
  final leading = context.iconKnob(label: 'Leading icon');
  final isObscured = context.knobs.boolean(label: 'Obscure text');
  final isEnabled = context.knobs.boolean(
    label: 'Enabled',
    initialValue: true,
  );

  return ShowcaseCenter(
    child: AppFieldOuterDecorator(
      decoration: AppFieldOuterDecoration(
        labelText: label,
        helperText: helper ?? (mask != null ? _maskHelp[mask] : null),
        errorText: error,
        isRequired: isRequired,
      ),
      child: AppTextInput(
        // A new field per mask: the formatter does not reformat old text.
        key: ValueKey(mask),
        hintText: hint ?? (mask != null ? _maskHint[mask] : null),
        mask: mask,
        obscureText: isObscured,
        decoration: AppFieldDecoration(
          leading: leading != null ? Icon(leading) : null,
          isEnabled: isEnabled,
          hasError: error != null,
        ),
      ),
    ),
  );
}

@widgetbook.UseCase(name: 'States', type: AppTextInput)
Widget buildAppTextInputStates(BuildContext context) {
  final hint = context.knobs.string(
    label: 'Hint',
    initialValue: 'Type something',
  );
  final text = context.knobs.string(
    label: 'Filled text',
    initialValue: 'name@example.com',
  );
  final leading = context.iconKnob(label: 'Leading icon');
  final leadingIcon = leading != null ? Icon(leading) : null;

  Widget field({
    String? label,
    String? helper,
    String? error,
    bool isRequired = false,
    bool isFilled = false,
    bool isEnabled = true,
    bool isObscured = false,
  }) {
    return AppFieldOuterDecorator(
      decoration: AppFieldOuterDecoration(
        labelText: label,
        helperText: helper,
        errorText: error,
        isRequired: isRequired,
      ),
      child: TextControllerBuilder(
        key: ValueKey(isFilled ? text : null),
        text: isFilled ? text : '',
        builder: (context, controller) => AppTextInput(
          controller: controller,
          hintText: hint,
          obscureText: isObscured,
          decoration: AppFieldDecoration(
            leading: leadingIcon,
            isEnabled: isEnabled,
            hasError: error != null,
          ),
        ),
      ),
    );
  }

  return ShowcasePage(
    children: [
      ShowcaseSection(
        title: 'States',
        child: ShowcaseWrap(
          children: [
            ShowcaseTile(
              label: 'Default',
              width: _tileWidth,
              child: field(label: 'Label'),
            ),
            ShowcaseTile(
              label: 'Filled',
              width: _tileWidth,
              child: field(label: 'Label', isFilled: true),
            ),
            ShowcaseTile(
              label: 'Required with helper',
              width: _tileWidth,
              child: field(
                label: 'Label',
                helper: 'Shown under the field',
                isRequired: true,
              ),
            ),
            ShowcaseTile(
              label: 'Error',
              width: _tileWidth,
              child: field(
                label: 'Label',
                error: 'Email is invalid',
                isFilled: true,
              ),
            ),
            ShowcaseTile(
              label: 'Disabled',
              width: _tileWidth,
              child: field(label: 'Label', isEnabled: false),
            ),
            ShowcaseTile(
              label: 'Disabled filled',
              width: _tileWidth,
              child: field(label: 'Label', isEnabled: false, isFilled: true),
            ),
            ShowcaseTile(
              label: 'Obscured',
              width: _tileWidth,
              child: field(label: 'Password', isObscured: true, isFilled: true),
            ),
            ShowcaseTile(
              label: 'No label',
              width: _tileWidth,
              child: field(),
            ),
          ],
        ),
      ),
      ShowcaseSection(
        title: 'Masks',
        child: ShowcaseWrap(
          children: [
            for (final mask in TextInputMask.values)
              ShowcaseTile(
                label: mask.name,
                width: _tileWidth,
                child: AppFieldOuterDecorator(
                  decoration: AppFieldOuterDecoration(
                    helperText: _maskHelp[mask],
                  ),
                  child: AppTextInput(mask: mask, hintText: _maskHint[mask]),
                ),
              ),
          ],
        ),
      ),
    ],
  );
}

const Map<TextInputMask, String> _maskHint = {
  TextInputMask.phone: '+1 202 555 0123',
  TextInputMask.number: '42',
  TextInputMask.numberSigned: '-42',
  TextInputMask.decimal: '3.1415',
  TextInputMask.decimal2: '19.99',
  TextInputMask.decimal2Signed: '-19.99',
  TextInputMask.noSpace: 'username',
};

const Map<TextInputMask, String> _maskHelp = {
  TextInputMask.phone: 'Formats as you type, phone keyboard',
  TextInputMask.number: 'Digits only',
  TextInputMask.numberSigned: 'Digits with an optional leading minus',
  TextInputMask.decimal: 'Comma becomes a dot, one separator',
  TextInputMask.decimal2: 'Up to two decimals',
  TextInputMask.decimal2Signed: 'Up to two decimals, optional minus',
  TextInputMask.noSpace: 'Rejects whitespace',
};
