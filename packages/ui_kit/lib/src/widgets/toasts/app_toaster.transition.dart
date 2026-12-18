part of 'app_toaster.dart';

class const _AnimatedToast({
  super.key,
  required final _ToastEntry entry,
  required final VoidCallback onDismissed,
}) extends StatefulWidget {
  @override
  State<_AnimatedToast> createState() => _AnimatedToastState();
}

class _AnimatedToastState()
    extends State<_AnimatedToast>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppDurations.slow,
  );

  late final CurvedAnimation _curve = CurvedAnimation(
    parent: _controller,
    curve: AppCurves.enter,
    reverseCurve: AppCurves.exit,
  );

  late final Animation<Offset> _slide = Tween(
    begin: const Offset(0, -1),
    end: Offset.zero,
  ).animate(_curve);

  Timer? _timer;
  bool _isDismissing = false;
  double _dragDistance = 0;

  @override
  void initState() {
    super.initState();

    _controller.forward();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _curve.dispose();
    _controller.dispose();

    super.dispose();
  }

  Future<void> dismiss() async {
    if (_isDismissing) {
      return;
    }

    _isDismissing = true;
    _timer?.cancel();

    await _controller.reverse();

    if (mounted) {
      widget.onDismissed();
    }
  }

  void _startTimer() {
    _timer?.cancel();

    if (_isDismissing) return;

    _timer = Timer(widget.entry.duration, dismiss);
  }

  void _onDragStart(DragStartDetails details) {
    _timer?.cancel();
    _dragDistance = 0;
  }

  void _onDragUpdate(DragUpdateDetails details) {
    _dragDistance += details.delta.dy;
  }

  void _onDragEnd(DragEndDetails details) {
    final isSwipeUp = (details.primaryVelocity ?? 0) < 0 || _dragDistance < 0;
    _dragDistance = 0;

    if (isSwipeUp) {
      unawaited(dismiss());
      return;
    }

    _startTimer();
  }

  void _onDragCancel() {
    _dragDistance = 0;
    _startTimer();
  }

  void _onDismissUpdate(DismissUpdateDetails details) {
    if (details.progress > 0) {
      _timer?.cancel();
      return;
    }

    if (!(_timer?.isActive ?? false)) {
      _startTimer();
    }
  }

  void _onSwipedAway(DismissDirection direction) {
    _isDismissing = true;
    _timer?.cancel();
    widget.onDismissed();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const .symmetric(
            horizontal: AppSpacingScale.xl,
            vertical: AppSpacingScale.md,
          ),
          child: SlideTransition(
            position: _slide,
            child: FadeTransition(
              opacity: _curve,
              child: GestureDetector(
                onVerticalDragStart: _onDragStart,
                onVerticalDragUpdate: _onDragUpdate,
                onVerticalDragEnd: _onDragEnd,
                onVerticalDragCancel: _onDragCancel,
                child: Dismissible(
                  key: ObjectKey(this),
                  resizeDuration: null,
                  onUpdate: _onDismissUpdate,
                  onDismissed: _onSwipedAway,
                  child: AppToast(
                    title: widget.entry.title,
                    message: widget.entry.message,
                    type: widget.entry.type,
                    onClose: dismiss,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
