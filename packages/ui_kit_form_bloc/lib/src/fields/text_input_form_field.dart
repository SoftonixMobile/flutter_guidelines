import 'package:flutter/services.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stx_flutter_form_bloc/stx_flutter_form_bloc.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:ui_kit_form_bloc/src/field_error_scope.dart';
import 'package:ui_kit_form_bloc/src/fields/text_field_bloc_mixin.dart';

class const TextInputFormField({
  super.key,
  required final TextFieldBloc fieldBloc,
  final FocusNode? focusNode,
  final FocusNode? nextFocusNode,
  final String? labelText,
  final String? hintText,
  final String? helperText,
  final AppFieldDecoration decoration = const AppFieldDecoration(),
  final TextInputMask? mask,
  final TextInputType? keyboardType,
  final TextInputAction? textInputAction,
  final List<TextInputFormatter>? inputFormatters,
  final bool obscureText = false,
  final bool autofocus = false,
  final Iterable<String>? autofillHints,
  final ValueChanged<String>? onSubmitted,
}) extends StatefulWidget {
  @override
  State<TextInputFormField> createState() => _TextInputFormFieldState();
}

class _TextInputFormFieldState()
    extends State<TextInputFormField>
    with FocusNodeStateMixin, TextFieldBlocMixin {
  @override
  TextFieldBloc get fieldBloc => widget.fieldBloc;

  @override
  FocusNode? get externalFocusNode => widget.focusNode;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TextFieldBloc, TextFieldBlocState>(
      bloc: widget.fieldBloc,
      builder: (context, state) {
        final outerDecoration = AppFieldOuterDecoration(
          labelText: widget.labelText,
          helperText: widget.helperText,
          errorText: FieldErrorScope.errorText(context, state.displayError),
          isRequired: state.isRequired,
        );
        final decoration = widget.decoration.copyWith(
          isEnabled:
              widget.decoration.isEnabled && state.enabled && !state.readOnly,
          hasError: widget.decoration.hasError || outerDecoration.hasError,
        );

        return AppFieldOuterDecorator(
          decoration: outerDecoration,
          child: AppTextInput(
            controller: controller,
            focusNode: focusNode,
            nextFocusNode: widget.nextFocusNode,
            decoration: decoration,
            hintText: widget.hintText,
            mask: widget.mask,
            keyboardType: widget.keyboardType,
            textInputAction: widget.textInputAction,
            inputFormatters: widget.inputFormatters,
            obscureText: widget.obscureText,
            autofocus: widget.autofocus,
            autofillHints: widget.autofillHints,
            onChanged: onFieldChanged,
            onSubmitted: widget.onSubmitted,
          ),
        );
      },
    );
  }
}
