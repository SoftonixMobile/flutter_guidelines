import 'package:stx_flutter_form_bloc/stx_flutter_form_bloc.dart';

import 'package:ui_kit/ui_kit.dart';

class CustomFormBlocListener<
  T extends FormBloc<SuccessType, String>,
  SuccessType
>({
  super.key,
  super.child,
  FormBlocListenerCallback<SuccessType, String>? onSubmitting,
  FormBlocListenerCallback<SuccessType, String>? onSuccess,
  FormBlocListenerCallback<SuccessType, String>? onFailure,
  FormBlocListenerCallback<SuccessType, String>? onCancel,
  super.formBloc,
}) extends FormBlocListener<T, SuccessType, String> {
  this
    : super(
        customListener: (context, state) {
          if (state.status.isLoading) {
            onSubmitting?.call(context, state);
          } else if (state.status.isSuccess) {
            onSuccess?.call(context, state);
          } else if (state.status.isFailure) {
            if (onFailure != null) {
              onFailure(context, state);
            } else {
              context.showToast(
                title: AppUiLocalizations.of(context).somethingWentWrong,
                message: state.error,
                type: .error,
              );
            }
          } else if (state.status.isCancelled) {
            onCancel?.call(context, state);
          }
        },
      );
}
