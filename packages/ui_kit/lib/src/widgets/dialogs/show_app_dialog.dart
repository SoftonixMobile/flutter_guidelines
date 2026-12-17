import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/index.dart';

Future<T?> showAppDialog<T>({
  required BuildContext context,
  required String routeName,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
  bool useRootNavigator = true,
}) {
  final colors = context.theme.colorsTheme;

  return showDialog<T>(
    context: context,
    routeSettings: RouteSettings(name: routeName),
    barrierDismissible: barrierDismissible,
    useRootNavigator: useRootNavigator,
    barrierColor: colors.scrim,
    builder: builder,
  );
}
