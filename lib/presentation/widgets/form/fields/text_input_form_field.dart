import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stx_flutter_form_bloc/stx_flutter_form_bloc.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/presentation/localization/index.dart';
import 'package:flutter_guidelines/presentation/utils/index.dart';

class const TextInputFormField({
  super.key,
  required final TextFieldBloc fieldBloc,
  final String? label,
  final String? hintText,
  final String? helperText,
  final Widget? leading,
  final bool isObscureText = false,
  final TextInputType? keyboardType,
  final Iterable<String>? autofillHints,
  final FocusNode? fieldFocusNode,
  final FocusNode? nextFieldFocusNode,
  final VoidCallback? onSubmit,
}) extends StatefulWidget {
  @override
  State<TextInputFormField> createState() => _TextInputFormFieldState();
}

class _TextInputFormFieldState() extends State<TextInputFormField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();

    _controller = TextEditingController(text: widget.fieldBloc.value);
  }

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  void _syncController(TextFieldBlocState state) {
    if (_controller.text == state.value) return;

    final previousSelection = _controller.selection;
    final offset = min(previousSelection.baseOffset, state.toString().length);

    _controller
      ..text = state.toString()
      ..selection = previousSelection.copyWith(
        baseOffset: offset,
        extentOffset: offset,
      );
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;

    return BlocBuilder<TextFieldBloc, TextFieldBlocState>(
      bloc: widget.fieldBloc,
      builder: (context, state) {
        _syncController(state);

        final errorText =
            FieldError.decode(state.displayError)?.localize(tr) ??
            state.displayError;

        return AppFieldOuterDecorator(
          decoration: AppFieldOuterDecoration(
            labelText: widget.label,
            helperText: widget.helperText,
            errorText: errorText,
            isRequired: state.isRequired,
          ),
          child: Focus(
            onFocusChange: (hasFocus) {
              if (!hasFocus) {
                widget.fieldBloc.focusChanged();
              }
            },
            child: AppTextInput(
              controller: _controller,
              focusNode: widget.fieldFocusNode,
              nextFocusNode: widget.nextFieldFocusNode,
              obscureText: widget.isObscureText,
              keyboardType: widget.keyboardType,
              autofillHints: widget.autofillHints,
              hintText: widget.hintText,
              decoration: AppFieldDecoration(
                leading: widget.leading,
                hasError: errorText != null,
              ),
              onChanged: widget.fieldBloc.changeValue,
              onSubmitted: (_) => widget.onSubmit?.call(),
            ),
          ),
        );
      },
    );
  }
}
