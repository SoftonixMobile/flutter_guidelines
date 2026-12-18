import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/app_spacing_scale.dart';
import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/decorators/app_field_types.dart';

class const AppFieldOuterDecorator({
  super.key,
  required final AppFieldOuterDecoration decoration,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final AppFieldOuterDecoration(:labelText, :helperText, :errorText) =
        decoration;

    return Column(
      mainAxisSize: .min,
      crossAxisAlignment: .stretch,
      children: [
        if (labelText case final labelText?)
          Padding(
            padding: const .only(bottom: AppSpacingScale.sm),
            child: _FieldLabel(
              text: labelText,
              isRequired: decoration.isRequired,
            ),
          ),
        child,
        if (errorText ?? helperText case final supportingText?)
          Padding(
            padding: const .only(top: AppSpacingScale.xs),
            child: _FieldSupportingText(
              text: supportingText,
              isError: errorText != null,
            ),
          ),
      ],
    );
  }
}

class const _FieldLabel({
  required final String text,
  required final bool isRequired,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);
    final textStyle = typography.bodySm;

    return Row(
      spacing: AppSpacingScale.xxs,
      children: [
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: .ellipsis,
            style: textStyle.withColor(colors.textSecondary),
          ),
        ),
        if (isRequired)
          Text(
            '*',
            style: textStyle.withColor(colors.danger),
          ),
      ],
    );
  }
}

class const _FieldSupportingText({
  required final String text,
  required final bool isError,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

    return Text(
      text,
      style: typography.bodySm.withColor(
        isError ? colors.danger : colors.textSecondary,
      ),
    );
  }
}
