import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoLocalizations, DefaultCupertinoLocalizations;
import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

sealed class const ShowcaseUiLocalizations() extends AppUiLocalizations {
  static const supportedLocales = [Locale('en'), Locale('fr')];

  static const List<LocalizationsDelegate<Object>> delegates = [
    _FallbackDelegate<MaterialLocalizations>(
      DefaultMaterialLocalizations.delegate,
    ),
    // The macOS and iOS text selection menu reads its labels from here.
    _FallbackDelegate<CupertinoLocalizations>(
      DefaultCupertinoLocalizations.delegate,
    ),
    DefaultWidgetsLocalizations.delegate,
    AppUiLocalizationsDelegate(_create),
  ];

  static AppUiLocalizations _create(Locale locale) {
    return switch (locale.languageCode) {
      'fr' => const _Fr(),
      _ => const _En(),
    };
  }
}

final class const _En() extends ShowcaseUiLocalizations {
  @override
  String get apply => 'Apply';

  @override
  String get cancel => 'Cancel';

  @override
  String get close => 'Close';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get noResults => 'No results';

  @override
  String get remove => 'Remove';

  @override
  String get search => 'Search';

  @override
  String get showPassword => 'Show password';

  @override
  String get somethingWentWrong => 'Something went wrong';
}

final class const _Fr() extends ShowcaseUiLocalizations {
  @override
  String get apply => 'Appliquer';

  @override
  String get cancel => 'Annuler';

  @override
  String get close => 'Fermer';

  @override
  String get hidePassword => 'Masquer le mot de passe';

  @override
  String get noResults => 'Aucun résultat';

  @override
  String get remove => 'Supprimer';

  @override
  String get search => 'Rechercher';

  @override
  String get showPassword => 'Afficher le mot de passe';

  @override
  String get somethingWentWrong => 'Une erreur est survenue';
}

/// Loads [_delegate]'s English resources for any locale, so material widgets
/// (dialog barriers, sheets) keep working when the catalogue shows a locale
/// that `DefaultMaterialLocalizations` does not support.
class const _FallbackDelegate<T>(final LocalizationsDelegate<T> _delegate)
    extends LocalizationsDelegate<T> {
  static const _fallbackLocale = Locale('en');

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<T> load(Locale locale) {
    final locale0 = _delegate.isSupported(locale) ? locale : _fallbackLocale;

    return _delegate.load(locale0);
  }

  @override
  bool shouldReload(_FallbackDelegate<T> old) => false;

  @override
  Type get type => T;
}
