import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/presentation/blocs/index.dart';
import 'package:flutter_guidelines/presentation/localization/index.dart';

class const ThemeSwitch({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    final isDark = context.theme.brightness == .dark;

    return AppSwitch(
      value: isDark,
      title: tr.common.darkModeLabel,
      onChanged: (value) =>
          context.read<ThemeCubit>().select(value ? .dark : .light),
    );
  }
}
