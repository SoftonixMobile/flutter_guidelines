import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/index.dart';

class const AppBottomSheet({
  super.key,
  final String? title,
  final Widget? header,
  final Widget? footer,
  final bool isScrollable = true,
  final bool hasFixedHeightWithKeyboard = false,
  required final Widget child,
}) extends StatelessWidget {
  static const _keyboardHeightFactor = 0.7;
  static const _minFixedHeight = 320.0;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);
    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;
    final bottomPadding = AppSpacing.lg + MediaQuery.paddingOf(context).bottom;

    final isFixedHeight = hasFixedHeightWithKeyboard && keyboardHeight > 0;
    final childPadding = EdgeInsets.fromLTRB(
      AppSpacing.xl2,
      0,
      AppSpacing.xl2,
      footer == null ? bottomPadding : 0,
    );

    final body = Column(
      mainAxisSize: isFixedHeight ? .max : .min,
      crossAxisAlignment: .stretch,
      children: [
        const _DragHandle(),
        if (title case final title?)
          Padding(
            padding: const .fromLTRB(
              AppSpacing.xl2,
              0,
              AppSpacing.xl2,
              AppSpacing.lg,
            ),
            child: Text(
              title,
              style: typography.titleSm.withColor(colors.textPrimary),
            ),
          ),
        if (header case final header?)
          Padding(
            padding: const .fromLTRB(
              AppSpacing.xl2,
              0,
              AppSpacing.xl2,
              AppSpacing.lg,
            ),
            child: header,
          ),
        Flexible(
          fit: isFixedHeight ? .tight : .loose,
          child: isScrollable
              ? SingleChildScrollView(
                  keyboardDismissBehavior: .onDrag,
                  padding: childPadding,
                  child: child,
                )
              : Padding(padding: childPadding, child: child),
        ),
        if (footer case final footer?)
          Padding(
            padding: .fromLTRB(
              AppSpacing.xl2,
              AppSpacing.xl2,
              AppSpacing.xl2,
              bottomPadding,
            ),
            child: footer,
          ),
      ],
    );

    if (!isFixedHeight) {
      return body;
    }

    // The sheet keeps about the same height when the keyboard opens. On a
    // short screen that leaves too little room, so take at least
    // [_minFixedHeight]; the route's max height still caps it.
    final screenHeight = MediaQuery.sizeOf(context).height;
    final fixedHeight = math.max(
      screenHeight * _keyboardHeightFactor - keyboardHeight,
      _minFixedHeight,
    );

    return SizedBox(height: fixedHeight, child: body);
  }
}

class const _DragHandle() extends StatelessWidget {
  static const _size = Size(96, 4);

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorsTheme;

    return Padding(
      padding: const .only(top: AppSpacing.md, bottom: AppSpacing.xl3),
      child: Center(
        child: SizedBox.fromSize(
          size: _size,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.border,
              borderRadius: const .all(.circular(AppRadius.pill)),
            ),
          ),
        ),
      ),
    );
  }
}
