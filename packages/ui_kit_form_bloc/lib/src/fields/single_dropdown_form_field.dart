import 'package:flutter/widgets.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stx_flutter_form_bloc/stx_flutter_form_bloc.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:ui_kit_form_bloc/src/field_error_scope.dart';
import 'package:ui_kit_form_bloc/src/fields/dropdown_items.dart';

class const SingleDropdownFormField<T>({
  super.key,
  required final SelectFieldBloc<T> fieldBloc,
  required final String Function(T option) optionLabel,
  final String? Function(T option)? optionSupportingText,
  final Widget? Function(T option)? optionLeading,
  final String? labelText,
  final String? hintText,
  final String? helperText,
  final AppFieldDecoration decoration = const AppFieldDecoration(),
  final bool isClearable = false,
  final bool isSearchable = false,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectFieldBloc<T>, SelectFieldBlocState<T>>(
      bloc: fieldBloc,
      builder: (context, state) {
        final outerDecoration = AppFieldOuterDecoration(
          labelText: labelText,
          helperText: helperText,
          errorText: FieldErrorScope.errorText(context, state.displayError),
          isRequired: state.isRequired,
        );

        final decoration = this.decoration.copyWith(
          isEnabled:
              this.decoration.isEnabled && state.enabled && !state.readOnly,
          hasError: this.decoration.hasError || outerDecoration.hasError,
        );

        return AppFieldOuterDecorator(
          decoration: outerDecoration,
          child: AppDropdown<T>(
            items: dropdownItems(
              options: state.options,
              disabledOptions: state.disabledOptions,
              optionLabel: optionLabel,
              optionSupportingText: optionSupportingText,
              optionLeading: optionLeading,
            ),
            values: [?state.value],
            minSelected: isClearable ? 0 : 1,
            isSearchable: isSearchable,
            decoration: decoration,
            hintText: hintText,
            sheetTitle: labelText,
            onChanged: (values) => fieldBloc.changeValue(values.firstOrNull),
            onClosed: fieldBloc.focusChanged,
          ),
        );
      },
    );
  }
}
