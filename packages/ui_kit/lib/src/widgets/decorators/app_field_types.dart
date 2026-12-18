import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/app_spacing_scale.dart';
import 'package:ui_kit/src/theme/index.dart';

class const AppFieldDecoration({
  final Widget? leading,
  final Widget? trailing,
  final double? height,
  final EdgeInsets padding = AppFieldDecoration.defaultPadding,
  final BorderRadius? borderRadius,
  final bool isEnabled = true,
  final bool hasError = false,
}) {
  static const defaultHeight = 48.0;
  static const defaultPadding = EdgeInsets.symmetric(
    horizontal: AppSpacingScale.md,
    vertical: AppSpacingScale.mdPlus,
  );
  static const defaultBorderRadius = BorderRadius.all(
    .circular(AppRadius.sm),
  );

  AppFieldDecoration copyWith({
    Widget? leading,
    Widget? trailing,
    double? height,
    EdgeInsets? padding,
    BorderRadius? borderRadius,
    bool? isEnabled,
    bool? hasError,
  }) {
    return AppFieldDecoration(
      leading: leading ?? this.leading,
      trailing: trailing ?? this.trailing,
      height: height ?? this.height,
      padding: padding ?? this.padding,
      borderRadius: borderRadius ?? this.borderRadius,
      isEnabled: isEnabled ?? this.isEnabled,
      hasError: hasError ?? this.hasError,
    );
  }

  TextStyle textStyle(ThemeData theme) {
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

    return typography.bodyLg.withColor(
      isEnabled ? colors.textPrimary : colors.grey,
    );
  }

  TextStyle hintStyle(ThemeData theme) {
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

    return typography.bodyLg.withColor(
      isEnabled ? colors.grey : colors.border,
    );
  }
}

class const AppFieldOuterDecoration({
  final String? labelText,
  final String? helperText,
  final String? errorText,
  final bool isRequired = false,
}) {
  bool get hasError => errorText != null;

  AppFieldOuterDecoration copyWith({
    String? labelText,
    String? helperText,
    String? errorText,
    bool? isRequired,
  }) {
    return AppFieldOuterDecoration(
      labelText: labelText ?? this.labelText,
      helperText: helperText ?? this.helperText,
      errorText: errorText ?? this.errorText,
      isRequired: isRequired ?? this.isRequired,
    );
  }
}
