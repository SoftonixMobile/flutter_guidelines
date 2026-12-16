import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/localization/app_ui_localizations.dart';

class const AppUiLocalizationsDelegate(
  final AppUiLocalizations Function(Locale locale) create,
) extends LocalizationsDelegate<AppUiLocalizations> {
  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<AppUiLocalizations> load(Locale locale) {
    return SynchronousFuture(create(locale));
  }

  @override
  bool shouldReload(AppUiLocalizationsDelegate old) => old.create != create;
}
