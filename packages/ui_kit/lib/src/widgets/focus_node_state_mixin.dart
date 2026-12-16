import 'package:flutter/widgets.dart';

mixin FocusNodeStateMixin<T extends StatefulWidget> on State<T> {
  FocusNode? _internalFocusNode;
  late FocusNode _attachedFocusNode;
  bool _hadFocus = false;

  FocusNode? get externalFocusNode;

  FocusNode get focusNode =>
      externalFocusNode ?? (_internalFocusNode ??= FocusNode());

  @override
  void initState() {
    super.initState();

    _attachFocusNode();
  }

  @override
  void didUpdateWidget(T oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (focusNode != _attachedFocusNode) {
      _attachedFocusNode.removeListener(_onFocusChanged);

      if (externalFocusNode != null) {
        _internalFocusNode?.dispose();
        _internalFocusNode = null;
      }

      _attachFocusNode();
    }
  }

  @override
  void dispose() {
    _attachedFocusNode.removeListener(_onFocusChanged);
    _internalFocusNode?.dispose();

    super.dispose();
  }

  void onFocusChanged({required bool hasFocus}) {}

  void _attachFocusNode() {
    _attachedFocusNode = focusNode..addListener(_onFocusChanged);
    _hadFocus = _attachedFocusNode.hasFocus;
  }

  void _onFocusChanged() {
    final hasFocus = _attachedFocusNode.hasFocus;
    if (hasFocus == _hadFocus) return;

    _hadFocus = hasFocus;
    onFocusChanged(hasFocus: hasFocus);
  }
}
