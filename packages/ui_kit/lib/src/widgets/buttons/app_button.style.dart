part of 'app_button.dart';

enum AppButtonVariant() {
  primary,
  secondary,
  destructive,
  ghost,
}

enum AppButtonSurface() {
  plain,
  glass,
}

enum AppButtonSize({
  required final double height,
  required final double horizontalPadding,
}) {
  xs(height: 28, horizontalPadding: AppSpacingScale.md),
  sm(height: 36, horizontalPadding: AppSpacingScale.md),
  md(height: 40, horizontalPadding: AppSpacingScale.mdPlus),
  lg(height: 44, horizontalPadding: AppSpacingScale.lg);

  static const double iconSize = AppIconSize.md;
  static const double gap = AppSpacingScale.xs;

  static const double iconSideInset = AppSpacingScale.xs;

  double get iconOnlyPadding => (height - iconSize) / 2;

  EdgeInsetsDirectional padding({
    required bool isIconOnly,
    required bool hasLeading,
    required bool hasTrailing,
  }) {
    if (isIconOnly) return .symmetric(horizontal: iconOnlyPadding);

    return .only(
      start: hasLeading ? horizontalPadding - iconSideInset : horizontalPadding,
      end: hasTrailing ? horizontalPadding - iconSideInset : horizontalPadding,
    );
  }

  TextStyle textStyle(
    AppTypographyTheme typography, {
    required Color color,
  }) => switch (this) {
    xs => typography.captionLg,
    sm || md => typography.bodySm,
    lg => typography.bodyLg,
  }.w600.withColor(color);
}

class const _GlassStyle({
  required final Color tint,
  required final Color foreground,
  required final LiquidGlassSettings settings,
  final bool hasRim = false,
}) {
  factory resolve({
    required ThemeData theme,
    required AppButtonVariant variant,
    required bool isEnabled,
  }) {
    final colors = theme.colorsTheme;

    return switch ((variant, isEnabled)) {
      (.primary, true) => _GlassStyle(
        tint: colors.primary,
        foreground: colors.onPrimary,
        settings: _primarySettings,
      ),
      (.destructive, true) => _GlassStyle(
        tint: colors.danger,
        foreground: colors.onPrimary,
        settings: _primarySettings,
      ),
      (.primary || .destructive, false) => _GlassStyle(
        tint: colors.border,
        foreground: colors.grey,
        settings: _primarySettings,
      ),
      (.secondary, _) => _GlassStyle(
        tint: colors.transparent,
        foreground: isEnabled ? colors.textPrimary : colors.grey,
        settings: const LiquidGlassSettings(contourStrength: 0),
        hasRim: true,
      ),
      (.ghost, _) => _GlassStyle(
        tint: colors.transparent,
        foreground: isEnabled ? colors.textPrimary : colors.grey,
        settings: const LiquidGlassSettings(contourStrength: 0),
      ),
    };
  }

  static const _primarySettings = LiquidGlassSettings(
    highlight: 1,
    contourStrength: 0,
  );
}

class const _PlainStyle({
  required final Color background,
  required final ShapeBorder shape,
  required final Color text,
  required final Color icon,
  required final List<BoxShadow> shadows,
}) {
  factory resolve({
    required ThemeData theme,
    required AppButtonVariant variant,
    required bool isEnabled,
    required bool isLoading,
    required Set<WidgetState> states,
  }) {
    final (colors, shadows) = (theme.colorsTheme, theme.shadowsTheme);
    final isFilled = states.contains(WidgetState.pressed) || isLoading;

    final (background, border, text, icon) = switch ((variant, isEnabled)) {
      (.primary || .destructive, false) => (
        colors.surfaceMuted,
        colors.border,
        colors.grey,
        colors.grey,
      ),
      (.secondary, false) => (
        colors.surface,
        colors.border,
        colors.grey,
        colors.grey,
      ),
      (.ghost, false) => (
        colors.transparent,
        null,
        colors.grey,
        colors.grey,
      ),
      (.primary, true) => (
        isFilled
            ? Color.alphaBlend(colors.pressedOverlay, colors.primary)
            : colors.primary,
        null,
        colors.onPrimary,
        colors.onPrimary,
      ),
      (.destructive, true) => (
        isFilled
            ? Color.alphaBlend(colors.pressedOverlay, colors.danger)
            : colors.danger,
        null,
        colors.onPrimary,
        colors.onPrimary,
      ),
      (.secondary, true) => (
        isFilled ? colors.surfaceMuted : colors.surface,
        colors.border,
        colors.textPrimary,
        colors.textSecondary,
      ),
      (.ghost, true) => (
        isFilled ? colors.surfaceMuted : colors.transparent,
        null,
        colors.textPrimary,
        colors.textSecondary,
      ),
    };

    return _PlainStyle(
      background: background,
      shape: StadiumBorder(
        side: border == null ? .none : BorderSide(color: border),
      ),
      text: text,
      icon: icon,
      shadows: isEnabled && variant != .ghost ? shadows.sm : const [],
    );
  }
}
