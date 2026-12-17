import 'package:flutter/services.dart';

import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/app_spacing_scale.dart';
import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/decorators/app_field_decorator.dart';
import 'package:ui_kit/src/widgets/decorators/app_field_types.dart';
import 'package:ui_kit/src/widgets/focus_node_state_mixin.dart';

class const RawTextInput({
  super.key,
  final TextEditingController? controller,
  final FocusNode? focusNode,
  final TextInputType? keyboardType,
  final TextInputAction? textInputAction,
  final List<TextInputFormatter>? inputFormatters,
  final bool obscureText = false,
  final bool autocorrect = true,
  final Iterable<String>? autofillHints,
  final int maxLines = 1,
  final bool expands = false,
  final String? hintText,
  final AppFieldDecoration decoration = const AppFieldDecoration(),
  final bool autofocus = false,
  final ValueChanged<String>? onChanged,
  final ValueChanged<String>? onSubmitted,
}) extends StatefulWidget {
  @override
  State<RawTextInput> createState() => _RawTextInputState();
}

class _RawTextInputState()
    extends State<RawTextInput>
    with FocusNodeStateMixin {
  @override
  FocusNode? get externalFocusNode => widget.focusNode;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colors = theme.colorsTheme;

    final decoration = widget.decoration;
    final AppFieldDecoration(:isEnabled, :hasError) = decoration;

    return TextFieldTapRegion(
      child: GestureDetector(
        onTap: isEnabled ? focusNode.requestFocus : null,
        child: ListenableBuilder(
          listenable: focusNode,
          builder: (context, child) {
            return AppFieldDecorator(
              decoration: decoration,
              isFocused: focusNode.hasFocus,
              isMultiline: widget.maxLines > 1,
              expands: widget.expands,
              child: child!,
            );
          },
          child: TextField(
            controller: widget.controller,
            focusNode: focusNode,
            enabled: isEnabled,
            scrollPadding: const .symmetric(
              horizontal: AppSpacingScale.xl2,
              vertical: AppSpacingScale.xl3,
            ),
            keyboardType: widget.keyboardType,
            textInputAction: widget.textInputAction,
            inputFormatters: widget.inputFormatters,
            autofillHints: widget.autofillHints,
            autocorrect: widget.autocorrect,
            autofocus: widget.autofocus,
            obscureText: widget.obscureText,
            enableSuggestions: !widget.obscureText,
            expands: widget.expands,
            minLines: widget.expands ? null : 1,
            maxLines: widget.expands ? null : widget.maxLines,
            style: decoration.textStyle(theme),
            cursorColor: hasError ? colors.danger : colors.primary,
            decoration: InputDecoration.collapsed(
              hintText: widget.hintText,
              hintStyle: decoration.hintStyle(theme),
            ),
            onTapOutside: (_) => focusNode.unfocus(),
            onChanged: widget.onChanged,
            onSubmitted: widget.onSubmitted,
          ),
        ),
      ),
    );
  }
}
