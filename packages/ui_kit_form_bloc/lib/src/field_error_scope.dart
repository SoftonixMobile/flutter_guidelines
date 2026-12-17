import 'package:flutter/widgets.dart';

typedef FieldErrorResolver = String Function(
  BuildContext context,
  String error,
);

/// Turns the error a field bloc emits (e.g. an encoded validator code) into
/// the text shown under the field. Without a scope the raw error is shown.
class const FieldErrorScope({
  super.key,
  required final FieldErrorResolver resolve,
  required super.child,
}) extends InheritedWidget {
  static String? errorText(BuildContext context, String? error) {
    if (error == null) return null;

    final scope = context.dependOnInheritedWidgetOfExactType<FieldErrorScope>();

    return scope?.resolve(context, error) ?? error;
  }

  @override
  bool updateShouldNotify(FieldErrorScope oldWidget) =>
      resolve != oldWidget.resolve;
}
