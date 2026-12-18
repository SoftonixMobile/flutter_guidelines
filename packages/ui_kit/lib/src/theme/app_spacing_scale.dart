/// The raw spacing scale. Internal to ui_kit: `AppSpacing` and `AppInsets`
/// map roles onto it, and ui_kit components use it for their own padding.
/// Not exported, so the app picks a role instead of a number.
abstract final class AppSpacingScale() {
  static const xxs = 2.0;
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const mdPlus = 14.0;
  static const lg = 16.0;
  static const xl = 20.0;
  static const xl2 = 24.0;
  static const xl3 = 32.0;
  static const xl4 = 40.0;
  static const xl5 = 48.0;
}
