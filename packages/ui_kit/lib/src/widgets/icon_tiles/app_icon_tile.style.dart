part of 'app_icon_tile.dart';

enum AppIconTileSize({
  required final double iconSize,
  required final double padding,
  required final double radius,
}) {
  /// 36: a stat in a card.
  sm(
    iconSize: AppIconSize.md,
    padding: AppSpacingScale.sm,
    radius: AppRadius.sm,
  ),

  /// 40: a toast.
  md(
    iconSize: AppIconSize.lg,
    padding: AppSpacingScale.sm,
    radius: AppRadius.sm,
  ),

  /// 48: a dialog.
  lg(
    iconSize: AppIconSize.lg,
    padding: AppSpacingScale.md,
    radius: AppRadius.md,
  );

  double get dimension => iconSize + padding * 2;
}

enum AppIconTileShape() {
  rounded,
  circle,
}
