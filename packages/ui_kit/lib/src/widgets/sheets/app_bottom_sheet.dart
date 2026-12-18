import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/app_spacing_scale.dart';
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
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);
    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;
    final bottomPadding =
        AppSpacingScale.lg + MediaQuery.paddingOf(context).bottom;

    final isFixedHeight = hasFixedHeightWithKeyboard && keyboardHeight > 0;
    final childPadding = EdgeInsets.fromLTRB(
      AppSpacingScale.xl2,
      0,
      AppSpacingScale.xl2,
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
              AppSpacingScale.xl2,
              0,
              AppSpacingScale.xl2,
              AppSpacingScale.lg,
            ),
            child: Text(
              title,
              style: typography.titleSm.withColor(colors.textPrimary),
            ),
          ),
        if (header case final header?)
          Padding(
            padding: const .fromLTRB(
              AppSpacingScale.xl2,
              0,
              AppSpacingScale.xl2,
              AppSpacingScale.lg,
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
              AppSpacingScale.xl2,
              AppSpacingScale.xl2,
              AppSpacingScale.xl2,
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
    // `minFixedHeight`; the route's max height still caps it.
    const keyboardHeightFactor = 0.7;
    const minFixedHeight = 320.0;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final fixedHeight = math.max(
      screenHeight * keyboardHeightFactor - keyboardHeight,
      minFixedHeight,
    );

    return SizedBox(height: fixedHeight, child: body);
  }
}

class const _DragHandle() extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorsTheme;
    const size = Size(96, 4);

    return Padding(
      padding: const .only(
        top: AppSpacingScale.md,
        bottom: AppSpacingScale.xl3,
      ),
      child: Center(
        child: SizedBox.fromSize(
          size: size,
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
