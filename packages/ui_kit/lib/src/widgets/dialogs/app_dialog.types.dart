import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/buttons/index.dart';

enum AppDialogType() {
  info,
  success,
  destructive;

  Color color(AppColorsTheme colors) => switch (this) {
    info => colors.primary,
    success => colors.success,
    destructive => colors.danger,
  };

  AppButtonVariant get primaryActionVariant => switch (this) {
    info || success => .primary,
    destructive => .destructive,
  };
}

class AppDialogAction {
  const new({
    required String this.label,
    this.onPressed,
  }) : closesDialog = true;

  const new cancel() : label = null, onPressed = null, closesDialog = true;

  const new submit({
    required String this.label,
    required VoidCallback this.onPressed,
  }) : closesDialog = false;

  final String? label;
  final VoidCallback? onPressed;
  final bool closesDialog;
}
