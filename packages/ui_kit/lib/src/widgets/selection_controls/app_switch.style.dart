part of 'app_switch.dart';

enum AppSwitchSize({
  required final double trackWidth,
  required final double trackHeight,
  required final double padding,
}) {
  sm(trackWidth: 40, trackHeight: 20, padding: 0),
  md(trackWidth: 44, trackHeight: 24, padding: 2);

  double get thumbSize => trackHeight - padding * 2;
}

class const _SwitchStyle({
  required final Color track,
  required final Color trackBorder,
  required final Color thumb,
  required final Color thumbBorder,
  required final List<BoxShadow> thumbShadows,
}) {
  factory resolve({
    required ThemeData theme,
    required AppSwitchSize size,
    required bool value,
    required bool isEnabled,
  }) {
    final (colors, shadows) = (theme.colorsTheme, theme.shadowsTheme);
    final isSmall = size == .sm;
    final isActive = isEnabled && value;

    return _SwitchStyle(
      track: switch ((isEnabled, value)) {
        (false, _) => colors.surfaceMuted,
        (true, true) => colors.primary,
        (true, false) => colors.border,
      },
      trackBorder: isSmall && !isActive ? colors.border : colors.transparent,
      thumb: isEnabled ? colors.onPrimary : colors.background,
      thumbBorder: switch ((isSmall, isActive)) {
        (false, _) => colors.transparent,
        (true, true) => colors.primary,
        (true, false) => colors.border,
      },
      thumbShadows: shadows.sm,
    );
  }
}
