part of 'app_toast.dart';

enum AppToastType() {
  info,
  success,
  error;

  IconData get icon => switch (this) {
    info => AppIcons.info,
    success => AppIcons.checkCircle,
    error => AppIcons.warningCircle,
  };

  Color color(AppColorsTheme colors) => switch (this) {
    info => colors.primary,
    success => colors.success,
    error => colors.danger,
  };
}
