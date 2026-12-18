import 'package:flutter/widgets.dart';

class const ValueBuilder<T>({
  super.key,
  required final T initialValue,
  required final Widget Function(
    BuildContext context,
    T value,
    ValueChanged<T> onChanged,
  )
  builder,
}) extends StatefulWidget {
  @override
  State<ValueBuilder<T>> createState() => _ValueBuilderState<T>();
}

class _ValueBuilderState<T>() extends State<ValueBuilder<T>> {
  late T _value = widget.initialValue;

  @override
  Widget build(BuildContext context) {
    return widget.builder(
      context,
      _value,
      (value) => setState(() => _value = value),
    );
  }
}
