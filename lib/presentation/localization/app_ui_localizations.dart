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
  String get apply => _tr.common.apply;

  @override
  String get cancel => _tr.common.cancel;

  @override
  String get close => _tr.common.close;

  @override
  String get hidePassword => _tr.common.hidePassword;

  @override
  String get noResults => _tr.common.noResults;

  @override
  String get remove => _tr.common.remove;

  @override
  String get search => _tr.common.search;

  @override
  String get showPassword => _tr.common.showPassword;

  @override
  String get somethingWentWrong => _tr.common.somethingWentWrong;
}
