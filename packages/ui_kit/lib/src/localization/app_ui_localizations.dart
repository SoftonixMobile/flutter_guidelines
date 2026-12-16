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

  String get close;
}
