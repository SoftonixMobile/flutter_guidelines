import 'package:flutter/widgets.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stx_flutter_form_bloc/stx_flutter_form_bloc.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:ui_kit_form_bloc/src/field_error_scope.dart';

class const CheckboxGroupFormField<T>({
  super.key,
  required final MultiSelectFieldBloc<T> fieldBloc,
  required final String Function(T option) optionLabel,
  final String? Function(T option)? optionSubtitle,
  final String? labelText,
  final String? helperText,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MultiSelectFieldBloc<T>, MultiSelectFieldBlocState<T>>(
      bloc: fieldBloc,
      builder: (context, state) {
        final canChange = state.enabled && !state.readOnly;

        return AppFieldOuterDecorator(
          decoration: AppFieldOuterDecoration(
            labelText: labelText,
            helperText: helperText,
            errorText: FieldErrorScope.errorText(context, state.displayError),
            isRequired: state.isRequired,
          ),
          child: Column(
            crossAxisAlignment: .stretch,
            spacing: AppSpacing.group,
            children: [
              for (final option in state.options)
                AppCheckbox(
                  value: state.value.contains(option),
                  title: optionLabel(option),
                  subtitle: optionSubtitle?.call(option),
                  onChanged:
                      canChange && !state.disabledOptions.contains(option)
                      ? (isChecked) => isChecked
                            ? fieldBloc.selectValue(option)
                            : fieldBloc.deselectValue(option)
                      : null,
                ),
            ],
          ),
        );
      },
    );
  }
}
