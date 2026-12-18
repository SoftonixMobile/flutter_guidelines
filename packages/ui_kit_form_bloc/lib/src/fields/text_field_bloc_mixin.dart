import 'dart:async';

import 'package:flutter/widgets.dart';

import 'package:stx_flutter_form_bloc/stx_flutter_form_bloc.dart';

import 'package:ui_kit/ui_kit.dart';

/// Keeps a [TextEditingController] in sync with a [TextFieldBloc] and marks
/// the field as touched when it loses focus.
mixin TextFieldBlocMixin<T extends StatefulWidget> on FocusNodeStateMixin<T> {
  late final TextEditingController controller;
  late TextFieldBloc _subscribedFieldBloc;
  StreamSubscription<String?>? _valueSubscription;

  TextFieldBloc get fieldBloc;

  @override
  void initState() {
    super.initState();

    controller = TextEditingController(text: fieldBloc.value);
    _subscribe();
  }

  @override
  void didUpdateWidget(T oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (fieldBloc != _subscribedFieldBloc) {
      unawaited(_valueSubscription?.cancel());

      _subscribe();
      _sync(fieldBloc.value);
    }
  }

  @override
  void dispose() {
    unawaited(_valueSubscription?.cancel());
    controller.dispose();

    super.dispose();
  }

  @override
  void onFocusChanged({required bool hasFocus}) {
    if (!hasFocus) {
      _subscribedFieldBloc.focusChanged();
    }
  }

  void onFieldChanged(String value) => fieldBloc.changeValue(value);

  void _subscribe() {
    _subscribedFieldBloc = fieldBloc;
    _valueSubscription = fieldBloc.valueStream.listen(_sync);
  }

  void _sync(String? value) {
    final text = value ?? '';
    final current = controller.value;

    if (text == current.text) return;

    final caret = current.selection.baseOffset;
    final keepsCaret =
        current.selection.isValid &&
        caret <= text.length &&
        text.startsWith(current.text.substring(0, caret));

    controller.value = .new(
      text: text,
      selection: .collapsed(offset: keepsCaret ? caret : text.length),
    );
  }
}
