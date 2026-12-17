import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgetbook.directories.g.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

final List<WidgetbookNode> catalogue = _statesFirst(directories);

List<WidgetbookNode> _statesFirst(List<WidgetbookNode> nodes) {
  return [
    for (final node in nodes)
      switch (node) {
        WidgetbookComponent(:final useCases) => node.copyWith(
          children: [
            ...useCases.where((useCase) => useCase.name == _statesName),
            ...useCases.where((useCase) => useCase.name != _statesName),
          ],
        ),
        WidgetbookNode(:final children?) => node.copyWith(
          children: _statesFirst(children),
        ),
        _ => node,
      },
  ];
}

const _statesName = 'States';

/// The app's font, declared in this package's pubspec.
const _fontFamily = 'Poppins';

@widgetbook.App()
class const WidgetbookApp({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Widgetbook(
      directories: catalogue,
      // ui_kit is built on `material_ui`, whose Theme and localizations are
      // not the ones of the `flutter/material` app Widgetbook would add, so
      // the addons below provide them instead.
      appBuilder: (_, child) => child,
      addons: [
        ViewportAddon([
          Viewports.none,
          IosViewports.iPhone13,
          IosViewports.iPhoneSE,
          AndroidViewports.samsungGalaxyS20,
          IosViewports.iPadAir4,
        ]),
        ThemeAddon<ThemeData>(
          themes: [
            WidgetbookTheme(
              name: 'Light',
              data: AppTheme.light(fontFamily: _fontFamily),
            ),
            WidgetbookTheme(
              name: 'Dark',
              data: AppTheme.dark(fontFamily: _fontFamily),
            ),
          ],
          themeBuilder: (_, theme, child) => Theme(data: theme, child: child),
        ),
        LocalizationAddon(
          locales: ShowcaseUiLocalizations.supportedLocales,
          localizationsDelegates: ShowcaseUiLocalizations.delegates,
        ),
        TextScaleAddon(),
        InspectorAddon(),
        BuilderAddon(
          name: 'Canvas',
          builder: (context, child) => UseCaseCanvas(
            path: WidgetbookState.of(context).path,
            child: child,
          ),
        ),
      ],
    );
  }
}
