part of 'app_button.dart';

class const _ButtonLayout({
  required final AppButtonSize size,
  required final bool isIconOnly,
  required final EdgeInsetsDirectional padding,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        minHeight: size.height,
        minWidth: isIconOnly ? size.height : 0,
      ),
      padding: padding,
      child: Center(
        widthFactor: 1,
        heightFactor: 1,
        child: child,
      ),
    );
  }
}

class const _GlassSurface({
  required final _GlassStyle style,
  required final AppButtonSize size,
  required final bool isIconOnly,
  required final EdgeInsetsDirectional padding,
  final String? semanticLabel,
  required final bool isLoading,
  required final VoidCallback? onPressed,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (shadows, gradients) = (theme.shadowsTheme, theme.gradientsTheme);
    final isInteractive = onPressed != null && !isLoading;

    Widget content = _ButtonLayout(
      size: size,
      isIconOnly: isIconOnly,
      padding: padding,
      child: child,
    );

    if (style.hasRim) {
      content = CustomPaint(
        painter: GlassSurfacePainter(
          shade: gradients.glassShade,
          highlightStroke: gradients.glassHighlightStroke,
        ),
        child: content,
      );
    }

    if (isInteractive) {
      content = GlassGlowLayer(
        child: GlassGlow(child: content),
      );
    }

    Widget button = LiquidGlass.auto(
      shape: LiquidRoundedRectangle(borderRadius: size.height / 2),
      settings: style.settings,
      shadows: shadows.glass,
      appearance: LiquidGlassAppearance.ios27Regular(
        brightness: theme.brightness,
        tint: style.tint,
      ),
      child: content,
    );

    if (isInteractive) {
      button = LiquidStretch(child: button);
    }

    return AppPressable(
      semanticLabel: semanticLabel,
      onPressed: isInteractive ? onPressed : null,
      child: button,
    );
  }
}

class const _PlainSurface({
  required final AppButtonVariant variant,
  required final AppButtonSize size,
  required final bool isIconOnly,
  required final EdgeInsetsDirectional padding,
  final String? semanticLabel,
  required final bool isLoading,
  required final VoidCallback? onPressed,
  required final Widget Function(_PlainStyle style) builder,
}) extends StatefulWidget {
  @override
  State<_PlainSurface> createState() => _PlainSurfaceState();
}

class _PlainSurfaceState() extends State<_PlainSurface> {
  final _statesController = WidgetStatesController();

  @override
  void dispose() {
    _statesController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return AppPressable(
      semanticLabel: widget.semanticLabel,
      statesController: _statesController,
      onPressed: widget.isLoading ? null : widget.onPressed,
      child: ValueListenableBuilder<Set<WidgetState>>(
        valueListenable: _statesController,
        builder: (context, states, _) {
          final style = _PlainStyle.resolve(
            theme: theme,
            variant: widget.variant,
            isEnabled: widget.onPressed != null,
            isLoading: widget.isLoading,
            states: states,
          );

          return DecoratedBox(
            decoration: ShapeDecoration(
              color: style.background,
              shape: style.shape,
              shadows: style.shadows,
            ),
            child: _ButtonLayout(
              size: widget.size,
              isIconOnly: widget.isIconOnly,
              padding: widget.padding,
              child: widget.builder(style),
            ),
          );
        },
      ),
    );
  }
}
