import 'package:flutter/widgets.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stx_flutter_form_bloc/stx_flutter_form_bloc.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:ui_kit_form_bloc/src/field_error_scope.dart';

class const SwitchFormField({
  super.key,
  required final BooleanFieldBloc fieldBloc,
  final String? title,
  final String? subtitle,
  final AppSwitchSize size = .md,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BooleanFieldBloc, BooleanFieldBlocState>(
      bloc: fieldBloc,
      builder: (context, state) {
        final canChange = state.enabled && !state.readOnly;

        return AppFieldOuterDecorator(
          decoration: AppFieldOuterDecoration(
            errorText: FieldErrorScope.errorText(context, state.displayError),
          ),
          child: AppSwitch(
            value: state.value ?? false,
            title: title,
            subtitle: subtitle,
            size: size,
            isRequired: state.isRequired,
            onChanged: canChange ? fieldBloc.changeValue : null,
          ),
        );
      },
    );
  }
}
