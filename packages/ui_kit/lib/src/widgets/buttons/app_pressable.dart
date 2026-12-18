import 'dart:async';

import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/index.dart';

class const AppPressable({
  super.key,
  final WidgetStatesController? statesController,
  final String? semanticLabel,
  final WidgetStateProperty<Decoration?>? decoration,
  required final VoidCallback? onPressed,
  required final Widget child,
}) extends StatefulWidget {
  @override
  State<AppPressable> createState() => _AppPressableState();
}

class _AppPressableState() extends State<AppPressable> {
  late final WidgetStatesController _statesController =
      widget.statesController ?? WidgetStatesController();
  final _pressStopwatch = Stopwatch();
  Timer? _releaseTimer;

  @override
  void initState() {
    super.initState();

    _statesController.update(.disabled, !_isEnabled);
  }

  @override
  void didUpdateWidget(AppPressable oldWidget) {
    super.didUpdateWidget(oldWidget);

    _statesController.update(.disabled, !_isEnabled);
    if (!_isEnabled) {
      _release();
    }
  }

  @override
  void dispose() {
    _releaseTimer?.cancel();
    if (widget.statesController == null) {
      _statesController.dispose();
    }

    super.dispose();
  }

  bool get _isEnabled => widget.onPressed != null;

  void _press() {
    _releaseTimer?.cancel();
    _pressStopwatch
      ..reset()
      ..start();
    _statesController.update(.pressed, true);
  }

  void _release() {
    _releaseTimer?.cancel();
    _statesController.update(.pressed, false);
  }

  void _releaseAfterMinDuration() {
    _releaseTimer?.cancel();
    _releaseTimer = Timer(
      AppDurations.fast - _pressStopwatch.elapsed,
      _release,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: _isEnabled,
      label: widget.semanticLabel,
      child: GestureDetector(
        behavior: .opaque,
        onTapDown: _isEnabled ? (_) => _press() : null,
        onTapUp: _isEnabled ? (_) => _releaseAfterMinDuration() : null,
        onTapCancel: _isEnabled ? _release : null,
        onTap: widget.onPressed,
        child: switch (widget.decoration) {
          null => widget.child,
          final decoration => ValueListenableBuilder<Set<WidgetState>>(
            valueListenable: _statesController,
            builder: (context, states, child) {
              return DecoratedBox(
                decoration: decoration.resolve(states) ?? const BoxDecoration(),
                child: child,
              );
            },
            child: widget.child,
          ),
        },
      ),
    );
  }
}
