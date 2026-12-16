import 'package:material_ui/material_ui.dart';
import 'package:ui_kit/ui_kit.dart'
    show AppUiLocalizations, AppUiLocalizationsDelegate;

import 'translations.g.dart';

class const AppUiLocalizationsImpl(final Translations _tr)
    extends AppUiLocalizations {
  static const delegate = AppUiLocalizationsDelegate(_create);

  static AppUiLocalizations _create(Locale locale) {
    final appLocale = AppLocaleUtils.parseLocaleParts(
      languageCode: locale.languageCode,
      scriptCode: locale.scriptCode,
      countryCode: locale.countryCode,
    );

    return AppUiLocalizationsImpl(appLocale.translations);
  }

  @override
  String get close => _tr.common.close;
}
