import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_guidelines/domain/repositories/index.dart';

@LazySingleton(scope: 'app')
class ThemeCubit(final ThemeRepository _themeRepository)
    extends Cubit<ThemeMode> {
  this : super(.system);

  Future<void> restore() async {
    final name = await _themeRepository.getThemeMode();

    if (ThemeMode.values.asNameMap()[name] case final mode?) {
      emit(mode);
    }
  }

  Future<void> select(ThemeMode mode) async {
    if (mode == state) return;

    emit(mode);

    try {
      await _themeRepository.saveThemeMode(mode.name);
    } catch (e, stackTrace) {
      addError(e, stackTrace);
    }
  }
}
