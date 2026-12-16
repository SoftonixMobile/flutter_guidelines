import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/index.dart';

const _maxHeightFactor = 0.9;

Future<T?> showAppBottomSheet<T>({
  required BuildContext context,
  required String routeName,
  required WidgetBuilder builder,
}) {
  final colors = context.theme.colorsTheme;
  final mqSize = MediaQuery.sizeOf(context);

  return showModalBottomSheet<T>(
    context: context,
    routeSettings: RouteSettings(
      name: routeName,
    ),
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: colors.surface,
    barrierColor: colors.scrim,
    constraints: BoxConstraints(
      maxHeight: mqSize.height * _maxHeightFactor,
    ),
    shape: const RoundedRectangleBorder(
      borderRadius: .vertical(top: .circular(AppRadius.xl)),
    ),
    clipBehavior: .antiAlias,
    builder: (context) {
      final mqInsets = MediaQuery.viewInsetsOf(context);

      return Padding(
        padding: .only(bottom: mqInsets.bottom),
        child: builder(context),
      );
    },
  );
}
