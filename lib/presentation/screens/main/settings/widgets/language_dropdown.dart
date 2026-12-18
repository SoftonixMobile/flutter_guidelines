import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:flutter_guidelines/presentation/blocs/index.dart';
import 'package:flutter_guidelines/presentation/localization/index.dart';

class const LanguageDropdown({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final tr = context.tr;

    return BlocBuilder<LocaleCubit, LocaleState>(
      builder: (context, state) {
        return AppFieldOuterDecorator(
          decoration: AppFieldOuterDecoration(
            labelText: tr.common.languageLabel,
          ),
          child: AppDropdown<AppLocale>(
            values: [state.current],
            minSelected: 1,
            sheetTitle: tr.common.languageLabel,
            decoration: const AppFieldDecoration(
              leading: Icon(AppIcons.language),
            ),
            items: [
              for (final locale in state.available)
                AppDropdownItem(
                  value: locale,
                  label: locale.getNativeName(tr),
                  supportingText: locale.languageTag,
                ),
            ],
            onChanged: (locales) async {
              if (locales.firstOrNull case final locale?) {
                await context.read<LocaleCubit>().select(locale);
              }
            },
          ),
        );
      },
    );
  }
}
