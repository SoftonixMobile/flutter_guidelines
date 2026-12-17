import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stx_flutter_form_bloc/stx_flutter_form_bloc.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:ui_kit_form_bloc/src/field_error_scope.dart';
import 'package:ui_kit_form_bloc/src/fields/text_field_bloc_mixin.dart';

class const TextAreaFormField({
  super.key,
  required final TextFieldBloc fieldBloc,
  final FocusNode? focusNode,
  final String? labelText,
  final String? hintText,
  final String? helperText,
  final AppFieldDecoration decoration = const AppFieldDecoration(),
  final int? maxLines,
  final bool autofocus = false,
}) extends StatefulWidget {
  @override
  State<TextAreaFormField> createState() => _TextAreaFormFieldState();
}

class _TextAreaFormFieldState()
    extends State<TextAreaFormField>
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
          child: AppTextArea(
            controller: controller,
            focusNode: focusNode,
            decoration: decoration,
            hintText: widget.hintText,
            maxLines: widget.maxLines,
            autofocus: widget.autofocus,
            onChanged: onFieldChanged,
          ),
        );
      },
    );
  }
}
