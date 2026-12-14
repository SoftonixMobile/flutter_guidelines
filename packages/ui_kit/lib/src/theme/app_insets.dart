import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/app_spacing.dart';

abstract final class AppInsets() {
  static const EdgeInsets page = .symmetric(
    horizontal: AppSpacing.lg,
    vertical: AppSpacing.xl2,
  );
  static const EdgeInsets pageHorizontal = .symmetric(
    horizontal: AppSpacing.lg,
  );

  static const EdgeInsets listItem = .symmetric(
    horizontal: AppSpacing.lg,
    vertical: AppSpacing.md,
  );
}
