import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/index.dart';

part 'app_circular_progress_indicator.style.dart';

class const AppCircularProgressIndicator({
  super.key,
  final AppCircularProgressIndicatorSize size = .md,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorsTheme;
    final color = IconTheme.of(context).color ?? colors.primary;

    return SizedBox.square(
      dimension: size.dimension,
      child: Padding(
        padding: .all(size.strokeWidth / 2),
        child: CircularProgressIndicator(
          strokeWidth: size.strokeWidth,
          strokeCap: .round,
          color: color,
          backgroundColor: color.withValues(alpha: 0.3),
        ),
      ),
    );
  }
}
