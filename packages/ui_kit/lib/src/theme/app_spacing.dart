import 'package:ui_kit/src/theme/app_spacing_scale.dart';

/// Gaps between siblings, by role: pick the one that says why the gap is
/// there. Retuning a role here moves every gap of that kind and nothing else.
/// For padding around content use `AppInsets`.
abstract final class AppSpacing() {
  /// Between sections of a page: greeting → stats → actions → lists.
  static const double section = AppSpacingScale.xl2;

  /// Between sibling blocks in a column: form fields, dialog body, error view.
  static const double stack = AppSpacingScale.lg;

  /// From a heading to its content, and between options of a group.
  static const double group = AppSpacingScale.md;

  /// Between cards in a list or a row of cards.
  static const double list = AppSpacingScale.md;

  /// From a leading element to the content beside it: avatar or icon ↔ text.
  static const double inline = AppSpacingScale.md;

  /// Between pieces inside one row: name ↔ time, icon ↔ input.
  static const double inlineTight = AppSpacingScale.sm;

  /// Between lines of a text block: title ↔ subtitle.
  static const double text = AppSpacingScale.xs;

  /// The thinnest separation: options of a dropdown.
  static const double hairline = AppSpacingScale.xxs;
}
