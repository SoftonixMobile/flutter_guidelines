import 'package:flutter/widgets.dart';

class const TextControllerBuilder({
  super.key,
  required final String text,
  required final Widget Function(
    BuildContext context,
    TextEditingController controller,
  )
  builder,
}) extends StatefulWidget {
  @override
  State<TextControllerBuilder> createState() => _TextControllerBuilderState();
}

class _TextControllerBuilderState() extends State<TextControllerBuilder> {
  late final _controller = TextEditingController(text: widget.text);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, _controller);
}
