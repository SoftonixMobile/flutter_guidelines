import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stx_flutter_form_bloc/stx_flutter_form_bloc.dart';

import 'package:ui_kit/ui_kit.dart';

class const FormSubmitButton<SuccessType, ErrorType>({
  super.key,
  required final FormBloc<SuccessType, ErrorType> formBloc,
  required final String label,
  final AppButtonSize size = .lg,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<
      FormBloc<SuccessType, ErrorType>,
      FormBlocState<SuccessType, ErrorType>
    >(
      bloc: formBloc,
      buildWhen: (previous, current) => previous.status != current.status,
      builder: (context, state) {
        return SizedBox(
          width: double.infinity,
          child: AppButton.primary(
            label: label,
            size: size,
            isLoading: state.status.isLoading,
            onPressed: formBloc.submit,
          ),
        );
      },
    );
  }
}
