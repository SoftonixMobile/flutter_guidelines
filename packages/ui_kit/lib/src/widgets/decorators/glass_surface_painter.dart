import 'package:flutter/widgets.dart';

class const GlassSurfacePainter({
  required final Gradient shade,
  required final Gradient highlightStroke,
}) extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final radius = Radius.circular(size.height / 2);

    canvas
      ..drawRRect(
        RRect.fromRectAndRadius(rect, radius),
        Paint()..shader = shade.createShader(rect),
      )
      ..drawRRect(
        RRect.fromRectAndRadius(rect.deflate(0.75), radius),
        Paint()
          ..style = .stroke
          ..strokeWidth = 1.5
          ..shader = highlightStroke.createShader(rect),
      );
  }

  @override
  bool shouldRepaint(GlassSurfacePainter oldDelegate) =>
      oldDelegate.shade != shade ||
      oldDelegate.highlightStroke != highlightStroke;
}
