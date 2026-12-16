part of 'app_circular_progress_indicator.dart';

enum AppCircularProgressIndicatorSize({
  required final double dimension,
  required final double strokeWidth,
}) {
  xs(dimension: AppIconSize.xs, strokeWidth: 1.5),
  sm(dimension: AppIconSize.sm, strokeWidth: 2),
  md(dimension: AppIconSize.md, strokeWidth: 2),
  lg(dimension: AppIconSize.lg, strokeWidth: 2.5),
}
