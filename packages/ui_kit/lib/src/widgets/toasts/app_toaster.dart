import 'dart:async';

import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/app_spacing_scale.dart';
import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/toasts/app_toast.dart';

part 'app_toaster.transition.dart';

/// Shows [AppToast]s above [child], like `ScaffoldMessenger` does for
/// snack bars.
///
/// Mount it once above the app's navigator:
///
/// ```dart
/// MaterialApp(builder: (context, child) => AppToaster(child: child!));
/// ```
///
/// Then show toasts with `context.showToast(...)` or
/// `AppToaster.of(context).show(...)`.
class const AppToaster({
  super.key,
  required final Widget child,
}) extends StatefulWidget {
  static AppToasterState of(BuildContext context) {
    if (maybeOf(context) case final state?) {
      return state;
    }

    throw FlutterError(
      'AppToaster.of() was called with a context that has no AppToaster '
      'above it.\n'
      'Mount one above the navigator: '
      'MaterialApp(builder: (context, child) => AppToaster(child: child!)).',
    );
  }

  static AppToasterState? maybeOf(BuildContext context) {
    return context.getInheritedWidgetOfExactType<_AppToasterScope>()?.state;
  }

  @override
  State<AppToaster> createState() => AppToasterState();
}

class AppToasterState() extends State<AppToaster> {
  final _entries = <_ToastEntry>[];

  AppToastController show({
    required String title,
    String? message,
    AppToastType type = .info,
    Duration duration = AppDurations.toast,
  }) {
    closeAll();

    final entry = _ToastEntry(
      controller: AppToastController._(this),
      title: title,
      message: message,
      type: type,
      duration: duration,
    );

    setState(() => _entries.add(entry));

    return entry.controller;
  }

  void closeAll() => [..._entries].forEach(_dismiss);

  void _close(AppToastController controller) {
    for (final entry in _entries) {
      if (entry.controller == controller) {
        return _dismiss(entry);
      }
    }
  }

  void _dismiss(_ToastEntry entry) {
    if (entry.key.currentState case final toast?) {
      unawaited(toast.dismiss());
    } else {
      _remove(entry);
    }
  }

  void _remove(_ToastEntry entry) {
    if (!mounted || !_entries.contains(entry)) return;

    setState(() => _entries.remove(entry));
    entry.controller._complete();
  }

  @override
  void dispose() {
    for (final entry in _entries) {
      entry.controller._complete();
    }
    _entries.clear();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _AppToasterScope(
      state: this,
      child: Stack(
        fit: .expand,
        children: [
          widget.child,
          for (final entry in _entries)
            _AnimatedToast(
              key: entry.key,
              entry: entry,
              onDismissed: () => _remove(entry),
            ),
        ],
      ),
    );
  }
}

final class AppToastController._(final AppToasterState _toaster) {
  final _closed = Completer<void>();

  Future<void> get closed => _closed.future;

  bool get isClosed => _closed.isCompleted;

  void close() => _toaster._close(this);

  void _complete() {
    if (!_closed.isCompleted) {
      _closed.complete();
    }
  }
}

extension AppToastContextX on BuildContext {
  AppToastController showToast({
    required String title,
    String? message,
    AppToastType type = .info,
    Duration duration = AppDurations.toast,
  }) {
    return AppToaster.of(this).show(
      title: title,
      message: message,
      type: type,
      duration: duration,
    );
  }
}

final class _ToastEntry({
  required final AppToastController controller,
  required final String title,
  required final String? message,
  required final AppToastType type,
  required final Duration duration,
}) {
  final key = GlobalKey<_AnimatedToastState>();
}

class const _AppToasterScope({
  required final AppToasterState state,
  required super.child,
}) extends InheritedWidget {
  @override
  bool updateShouldNotify(_AppToasterScope oldWidget) {
    return state != oldWidget.state;
  }
}
