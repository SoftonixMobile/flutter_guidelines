import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/localization/index.dart';
import 'package:ui_kit/src/services/text_input_mask.dart';
import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/buttons/app_pressable.dart';
import 'package:ui_kit/src/widgets/decorators/app_field_types.dart';
import 'package:ui_kit/src/widgets/inputs/raw_text_input.dart';

class const AppTextInput({
  super.key,
  final TextEditingController? controller,
  final FocusNode? focusNode,
  final FocusNode? nextFocusNode,
  final TextInputMask? mask,
  final TextInputType? keyboardType,
  final TextInputAction? textInputAction,
  final List<TextInputFormatter>? inputFormatters,
  final bool obscureText = false,
  final Iterable<String>? autofillHints,
  final String? hintText,
  final AppFieldDecoration decoration = const AppFieldDecoration(),
  final bool autofocus = false,
  final ValueChanged<String>? onChanged,
  final ValueChanged<String>? onSubmitted,
}) extends StatefulWidget {
  @override
  State<AppTextInput> createState() => _AppTextInputState();
}

class _AppTextInputState() extends State<AppTextInput> {
  late bool _isObscured = widget.obscureText;

  @override
  void didUpdateWidget(AppTextInput oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.obscureText != oldWidget.obscureText) {
      _isObscured = widget.obscureText;
    }
  }

  void _onSubmitted(String value) {
    widget.nextFocusNode?.requestFocus();
    widget.onSubmitted?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    final decoration = widget.decoration;

    return RawTextInput(
      controller: widget.controller,
      focusNode: widget.focusNode,
      decoration: widget.obscureText
          ? decoration.copyWith(
              trailing: _ObscureToggle(
                isObscured: _isObscured,
                isEnabled: decoration.isEnabled,
                onPressed: () => setState(() => _isObscured = !_isObscured),
              ),
            )
          : decoration,
      hintText: widget.hintText,
      keyboardType: widget.keyboardType ?? widget.mask?.keyboardType,
      textInputAction:
          widget.textInputAction ??
          (widget.nextFocusNode != null ? .next : .done),
      inputFormatters: [
        ...?widget.mask?.formatters,
        ...?widget.inputFormatters,
      ],
      obscureText: _isObscured,
      autofocus: widget.autofocus,
      autocorrect: false,
      autofillHints: widget.autofillHints,
      onChanged: widget.onChanged,
      onSubmitted: _onSubmitted,
    );
  }
}

class const _ObscureToggle({
  required final bool isObscured,
  required final bool isEnabled,
  required final VoidCallback onPressed,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final localizations = AppUiLocalizations.of(context);

    return AppPressable(
      semanticLabel: isObscured
          ? localizations.showPassword
          : localizations.hidePassword,
      onPressed: isEnabled ? onPressed : null,
      child: Icon(
        isObscured ? AppIcons.visibilityOn : AppIcons.visibilityOff,
      ),
    );
  }
}
