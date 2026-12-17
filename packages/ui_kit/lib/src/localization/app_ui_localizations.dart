import 'package:flutter/widgets.dart';

abstract class const AppUiLocalizations() {
  static AppUiLocalizations of(BuildContext context) {
    final localizations = Localizations.of<AppUiLocalizations>(
      context,
      AppUiLocalizations,
    );

    assert(
      localizations != null,
      'No AppUiLocalizations found. Register an AppUiLocalizationsDelegate '
      'in MaterialApp.localizationsDelegates.',
    );

    return localizations!;
  }

  String get apply;

  String get cancel;

  String get close;

  String get hidePassword;

  String get noResults;

  String get remove;

  String get search;

  String get showPassword;

  String get somethingWentWrong;
}
