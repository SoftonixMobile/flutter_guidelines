import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/app_spacing_scale.dart';

/// Padding around content, by role. For gaps between siblings use
/// `AppSpacing`.
abstract final class AppInsets() {
  /// Around the content of a screen.
  static const EdgeInsets page = .symmetric(
    horizontal: AppSpacingScale.lg,
    vertical: AppSpacingScale.xl2,
  );

  /// The horizontal gutter of a screen alone.
  static const EdgeInsets pageHorizontal = .symmetric(
    horizontal: AppSpacingScale.lg,
  );

  /// Around a full-width row of a list.
  static const EdgeInsets listItem = .symmetric(
    horizontal: AppSpacingScale.lg,
    vertical: AppSpacingScale.md,
  );

  /// Inside a card: the default of `AppCard`.
  static const EdgeInsets card = .all(AppSpacingScale.lg);

  /// Inside a dense card or row, such as a chat in a list.
  static const EdgeInsets cardCompact = .all(AppSpacingScale.md);

  /// Inside a prominent surface: the login card, the drawer header.
  static const EdgeInsets panel = .all(AppSpacingScale.xl2);
}
