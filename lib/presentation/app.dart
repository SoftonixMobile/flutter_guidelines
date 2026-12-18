import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

import 'package:ui_kit_form_bloc/ui_kit_form_bloc.dart';

import 'package:flutter_guidelines/core/index.dart';

import 'blocs/index.dart';
import 'localization/index.dart';
import 'router/index.dart';
import 'theme/index.dart';
import 'utils/index.dart';
import 'widgets/index.dart';

class FlutterGuidelinesApp({super.key}) extends StatelessWidget {
  final _appRouter = getIt<AppRouter>();

  @override
  Widget build(BuildContext context) {
    return _AppStateWrapper(
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) => MaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(fontFamily: FontFamily.poppins),
          darkTheme: AppTheme.dark(fontFamily: FontFamily.poppins),
          themeMode: themeMode,
          builder: (context, child) {
            return AppToaster(
              child: AppUpgraderDialog(
                navigatorKey: _appRouter.navigatorKey,
                child: FieldErrorScope(
                  resolve: _resolveFieldError,
                  child: child!,
                ),
              ),
            );
          },
          routerConfig: _appRouter.config(
            navigatorObservers: () => [
              RouterObserver(getIt<Logger>()),
              AutoRouteObserver(),
            ],
          ),
          locale: TranslationProvider.of(context).flutterLocale,
          supportedLocales: AppLocaleUtils.supportedLocales,
          localizationsDelegates: const [
            ...GlobalMaterialLocalizations.delegates,
            AppUiLocalizationsImpl.delegate,
          ],
        ),
      ),
    );
  }

  static String _resolveFieldError(BuildContext context, String error) {
    return FieldError.decode(error)?.localize(context.tr) ?? error;
  }
}

class const _AppStateWrapper({
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: getIt<AppConfig>(),
      child: MultiBlocProvider(
        providers: [
          BlocProvider.value(
            value: getIt<LocaleCubit>(),
          ),
          BlocProvider.value(
            value: getIt<ThemeCubit>(),
          ),
          BlocProvider(
            create: (context) =>
                getIt<SessionBloc>()..add(const SessionEvent.subscribe()),
          ),
        ],
        child: child,
      ),
    );
  }
}
