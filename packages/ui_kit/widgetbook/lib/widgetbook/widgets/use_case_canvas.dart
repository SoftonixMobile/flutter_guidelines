import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

class const UseCaseCanvas({
  super.key,
  required final String? path,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorsTheme;

    // Text and icon defaults come from AppTheme, as in the app.
    return Material(
      color: colors.background,
      child: AppToaster(
        child: _UseCaseScope(
          useCase: child,
          child: HeroControllerScope.none(
            child: Navigator(
              key: ValueKey(path),
              onGenerateRoute: (settings) {
                return PageRouteBuilder<void>(
                  settings: settings,
                  transitionDuration: .zero,
                  reverseTransitionDuration: .zero,
                  pageBuilder: (context, _, _) => const _UseCase(),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// Hands the current use case to the navigator's first route, which is built
/// once: knob changes rebuild [_UseCase] through this scope.
class const _UseCaseScope({
  required final Widget useCase,
  required super.child,
}) extends InheritedWidget {
  @override
  bool updateShouldNotify(_UseCaseScope oldWidget) {
    return useCase != oldWidget.useCase;
  }
}

class const _UseCase() extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<_UseCaseScope>()!.useCase;
  }
}
