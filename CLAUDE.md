# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Flutter mobile application template following Clean Architecture with BLoC pattern. Monorepo organized as a pub workspace: the root app plus the local packages under `packages/` (see Local Packages). Uses extensive code generation (Freezed, JSON serializable, auto_route, injectable, flutter_gen).

## Toolchain

- Flutter pinned via FVM in `.fvmrc` (currently 3.50.1). Prefer `fvm flutter ...` / `fvm dart ...` locally.
- Dart SDK `^3.14.0`, Flutter `^3.50.0`. Code uses Dart 3.13 **primary constructors** and **dot shorthands** (see Code Style).

## Common Commands

```bash
make get            # dart pub get (resolves the whole workspace)
make build          # Run build_runner (generates *.g.dart, *.freezed.dart, *.config.dart, *.gr.dart)
make watch          # Run build_runner in watch mode
make lang           # Generate localization files in lib/presentation/localization/
make lint           # dart analyze --fatal-infos .
make sort           # Sort imports via tidy_imports
make fix            # dart fix --apply
make format         # dart format + make lang
make refactor       # Full pipeline: build → lang → fix → sort → lint
make splash         # Generate splash screen via flutter_native_splash
make icon           # Generate app icons via flutter_launcher_icons
make setup_hooks    # Install git hooks (pre-commit: tidy_imports --exit-if-changed + analyze)
make widgetbook     # Run the ui_kit Widgetbook catalogue on macOS
```

After modifying models, BLoCs, routes, or DI registrations, always run `make build` to regenerate code.

**Running tests:**
```bash
flutter test                                          # All tests
flutter test test/unit_test/blocs/session/session_bloc_test.dart  # Single file
flutter test --name "Session bloc"                    # By name pattern
flutter test --coverage                               # With coverage
```

## Running the app

Config keys (`ENV`, `APP_API_URL`) are passed as dart-defines from `.env.dev` / `.env.prod`. These are git-ignored (`.env*`); copy `.env.example` (committed, keys only) and fill in real values locally. `AppConfig.fromEnvironment()` reads and validates them at startup: a missing or empty key, an unknown `ENV` or a non-absolute `APP_API_URL` throws a `ConfigException` before `runApp`, so running without `--dart-define-from-file` fails immediately with a message saying what to fix:

```bash
flutter run --dart-define-from-file=.env.dev
flutter run --dart-define-from-file=.env.prod --release
```

VS Code `launch.json` has `dev debug`, `dev release`, `prod debug`, `prod release` preconfigured.

## Config

`AppConfig` (`lib/core/config/app_config.dart`) is an immutable value object with `environment` (`AppEnvironment.dev` / `.prod`), `apiUrl` (`Uri`) and `enableConsoleLogs` (= debug build). `AppConfig.parse(Map<String, String>, {isDebugBuild})` is the pure, unit-testable parser. The config is created first in `initializeApp()`, registered in get_it by `configureAppDependencies(config:, logger:)`, and provided to widgets by a `RepositoryProvider` in `_AppStateWrapper` (`context.config`, via `AppConfigX` in `lib/presentation/utils/`). In tests, construct one with `testConfig(...)` (`test/helpers/test_app_config.dart`) instead of mocking it.

Rules:
- `String.fromEnvironment` appears only in `AppConfig.fromEnvironment()`.
- No static config access: inject `AppConfig`.
- `packages/*` never import `AppConfig`; pass primitives.
- `lib/domain` never imports `AppConfig`.
- Dart-defines are baked into the binary in plain text. Never put secrets in `.env.*`.
- A new key goes into `.env.example`, `.env.dev`, `.env.prod`, `AppConfig.parse` (with validation), `testConfig` and `app_config_test.dart`.

## Architecture

**Clean Architecture layers:**
- `lib/core/` — Config (`AppConfig` value object + `AppEnvironment` enum, built once from dart-defines; see Config), constants, base exceptions (`AppException`, `ConfigException`), initialization, DI (get_it + injectable), abstract `Logger`, utils
- `lib/domain/` — Domain models (`UserData`, `Post` class, typedef aliases `Chat` / `UserProfile` of `app_api` wire types, `AuthStatus` re-export), repository re-exports
- `lib/data/` — Repositories (extend `stx_repository` base), wire ↔ domain mappers (`lib/data/mappers/`), logger implementations
- `lib/presentation/` — App entry, BLoCs, screens, router (auto_route), localization, theme/design system, reusable widgets

**Model naming:** wire types in `packages/app_api` and their domain names in `lib/domain/models` follow `docs/model_naming.md`.

**Dependency injection has two phases (`lib/core/injector/injector.dart`):**
1. `configureAppDependencies()` — core singletons (`AppConfig`, AppRouter, Logger, `AuthSession` with `baseUrl: config.apiUrl` and `tokenRefresher: AuthTokenRefresher.refresh`, `ApiClient` with the same `baseUrl` and that session), all `app_api` services (`AppApiPackageModule`), and `scope: 'app'` dependencies (AuthRepository, SessionBloc, LoginFormBloc).
2. `configureUserDependencies()` — pushed as the `'user'` scope in `MainScopeProvider.initState` (wraps `MainWrapperScreen`); registers `UserData` and user-scoped repositories/BLoCs.

User-scoped dependencies are torn down when `MainScopeProvider.dispose()` calls `getIt.dropScope('user')`.

**App initialization sequence** (`lib/core/initialization/app_initialization.dart`):
Config (`AppConfig.fromEnvironment()`, fails fast) → Splash → Logger (MultiLogger) → Crashlytics → BlocObserver → `configureAppDependencies()` → Locale (`LocaleCubit.restore()`) → Theme (`ThemeCubit.restore()`) → Validators

**Navigation:** auto_route with declarative routing at root. `RootScreen` switches between `LoginRoute` and `MainRouter` based on `SessionBloc` state. `MainWrapperScreen` (annotated `@RoutePage(name: 'MainRouter')`) manages user scope lifecycle. `MainScreen` uses `AutoTabsScaffold` with 3 bottom tabs (Dashboard, Messages, Settings) and an `AppDrawer` as endDrawer.

**Route tree:**
```
/ (RootRoute — declarative: Login or MainRouter)
  LoginRoute
  MainRouter (MainWrapperScreen — pushes user DI scope)
    MainRoute (MainScreen — tabbed scaffold)
      DashboardRoute
      MessagesRoute (CustomTabsRouter: Chats + Posts tabs)
        ChatsRoute
        PostsRoute
      SettingsRoute
    PostFormRoute
    ChatDetailsRoute
```

## Local Packages

The repo is a pub workspace: the root `pubspec.yaml` lists every package under `workspace:` (including `packages/ui_kit/widgetbook`) and each package's pubspec has `resolution: workspace`. One `pub get` (from any member) resolves all of them into the single root `pubspec.lock` and `.dart_tool/`; packages have no lockfile of their own. `dependency_overrides` live only in the root pubspec and apply to every package. A new package goes into the root `workspace:` list and gets `resolution: workspace`.

- `packages/api_client/` — Generic HTTP client, no knowledge of a specific backend and no DI or codegen: abstract `ApiClient` (requests only) + `DioApiClient`, abstract `AuthSession` (token and auth status) + `DioAuthSession` with Fresh auth, `SecureTokenStorage` and an optional `tokenRefresher`, `AuthToken` (session credentials) and `AuthStatus`, `ApiException` + mapper, `JsonParser`/`JsonDataParser`, `RequestOptions`, `Response`. Single entry point `package:api_client/api_client.dart`.
- `packages/app_api/` — The app's backend API on top of `api_client`: wire models (`UserProfileDto`, `ChatDto`, `PostDto`, `TokenResponse`; re-exports `AuthStatus`) and endpoint services (AuthService, UserService, PostsService, ChatsService, SessionService). Has its own injectable micro-package module (`AppApiPackageModule`). Endpoint services take an `ApiClient`; only `SessionService` takes the `AuthSession`. `AuthTokenRefresher.refresh` is the token refresh call (for now a stub that returns a fixed token, like `AuthService.signIn`): it is not registered in DI and must send its request through the client `DioAuthSession` passes to it. Services register their JSON types via `_client.registerType(Model.fromJson)` in constructors. Backend-specific code goes here, never in `api_client`.
- `packages/stx_repository/` — Base repository abstraction with mixins: `SyncLoadRepositoryMixin`, `StreamRepositoryMixin`, `TTLRefreshRepositoryMixin`, `DisposableRepositoryMixin`
- `packages/ui_kit/` — Design system. Single entry point `package:ui_kit/ui_kit.dart`. Tokens in `lib/src/theme/`: `AppColors` + `AppColorsTheme` (widgets read colors only from `AppColorsTheme`, including `transparent`, `scrim`, `pressedOverlay`, `accent` (violet, for highlighted content), `accentGlow` (its shadow) and `highlight` (the glass rim); the raw `AppColors` palette appears only in the theme definitions), `AppTypography` + `AppTypographyTheme`, `AppShadowsTheme` (`sm`, `md`, `lg`, `glass`, `accent` glow), `AppGradientsTheme` (`glassShade`, `glassHighlightStroke`; `context.theme.gradientsTheme`), static `AppSpacing` (gap roles: `section`, `stack`, `group`, `list`, `inline`, `inlineTight`, `text`, `hairline`), `AppInsets` (padding roles: `page`, `pageHorizontal`, `listItem`, `card`, `cardCompact`, `panel`), `AppRadius`, `AppBorderWidth`, `AppIconSize`, `AppDurations`, `AppCurves`; `AppIcons` (all app icons: Material + custom SVGs from `assets/icons/` compiled into the `AppCustomIcons` font by `make icons` in the package); `AppTheme.light/dark(fontFamily:)`, both `AppTheme.fromColors(colors, fontFamily:)`: one `AppColorsTheme` decides the mode, and brightness (from `background`), `AppShadowsTheme.fromColors`, `AppGradientsTheme.fromColors`, typography and the Material theme (default text style, icon color) derive from it, so a new mode (high contrast, a brand) is one more `AppColorsTheme`; `AppIcons.all` lists every icon by name, so a new icon goes there too. A widget's companion file is named `<widget>.<aspect>.dart` (`app_button.style.dart`, `app_button.surface.dart`, `app_dialog.types.dart`) only when `<widget>.dart` exists; a file shared by several widgets keeps underscores (`app_field_types.dart`, `selection_control_style.dart`). Widgets in `lib/src/widgets/`: `AppButton` (`.primary` / `.secondary` / `.icon`, `variant: .primary | .secondary | .destructive | .ghost` (`.ghost`: no fill or border until pressed, e.g. a close button), `surface: .plain | .glass` via `liquid_glass_renderer`, sizes `xs`–`lg`, `isLoading`), `AppPressable`, `AppCard` (bordered surface, pressable with `onPressed`; `variant: .plain | .accent`, accent border and glow for highlighted content), `AppListItem` (`AppCard` row: leading, title, subtitle, trailing), `AppAvatar` (`image` or the first letter of `name`, sizes `md` / `lg`, `isOnline` green status dot), `AppBadge` (`count` on a pill, `max+` above `max` (99), primary unless `color`; a single digit is a circle, its height the caption line plus padding), `AppIconTile` (an icon on a tint of its `color`, default primary; sizes `sm` 36 stat, `md` 40 toast, `lg` 48 dialog, each icon + padding; `shape: .rounded | .circle`; the leading mark of `_StatCard`, `AppToast` and `AppDialog`), `AppCircularProgressIndicator` (primary unless `color` is given), `AppBottomNavigationBar` (`items` of `AppBottomNavigationItem(icon:, activeIcon:, label:)`, `currentIndex`, `onChanged`; `MainScreen`'s tab bar), inputs (`AppTextInput` with `TextInputMask` and an obscure toggle, `AppTextArea`, `AppSearchInput`; all draw through `AppFieldDecorator` and take an `AppFieldDecoration` value object: leading, trailing, height, padding, radius, `isEnabled`, `hasError`; `FocusNodeStateMixin` for custom inputs), `AppFieldOuterDecorator` + `AppFieldOuterDecoration` (label, required mark, helper or error text around any field), `AppDropdown<T>` (`AppDropdownItem`s, `mode: .single | .multiple` with removable tags, `minSelected`, `isSearchable`; disabled by a `null` `onChanged` or `decoration.isEnabled: false`; opens the internal `DropdownSheet` via `showAppBottomSheet`), selection controls (`AppCheckbox` with `value: null` as mixed, `AppRadio<T>` with `value` / `groupValue`, `AppSwitch` with sizes `sm` / `md`; each takes an optional `title` and `subtitle` and is disabled by a `null` `onChanged`; `AppCheckbox` and `AppSwitch` take `isRequired`, a red `*` after the title), `AppBottomSheet` (title, header, scrolling child, footer; shown by `showAppBottomSheet(context:, builder:)`), `AppDialog` (`title`, `message`, `icon`, `type: .info | .success | .destructive`, `children`, `actions`; shown by `showAppDialog(context:, routeName:, builder:)`, on the root navigator unless `useRootNavigator: false`; centered with a tinted icon when `icon` is set; first `AppDialogAction` is the primary button (red `.destructive` button for `type: .destructive`); `AppDialogAction(label:, onPressed:)` closes the dialog first, `.cancel()` closes with the localized label, `.submit(...)` does not close), `AppToast` (the toast's look only, `type: .info | .success | .error`) shown by the `AppToaster` host, which `MaterialApp.builder` mounts above the navigator (like `ScaffoldMessenger`): `context.showToast(title:, message:, type:, duration:)` or `AppToaster.of(context).show(...)` returns an `AppToastController` (`close()`, `closed` future); a new toast replaces the one on screen; it hides after `AppDurations.toast`, on swipe or on the close button; `closeAll()`; a `GlobalKey<AppToasterState>` shows one without a context. Widget strings come from abstract `AppUiLocalizations` (`lib/src/localization/`), never from `MaterialLocalizations`; the app implements it in `AppUiLocalizationsImpl` (`lib/presentation/localization/`, backed by slang) and registers `AppUiLocalizationsImpl.delegate` in `localizationsDelegates`. A new string goes into `AppUiLocalizations`, `AppUiLocalizationsImpl`, the `resources/langs` JSON files and widgetbook's `ShowcaseUiLocalizations`. `liquid_glass_renderer` needs `equatable ^2`, so the root pubspec overrides it. Widgetbook catalogue in `packages/ui_kit/widgetbook/` (own Flutter app, `widgetbook_generator`): `make widgetbook` to run it; a new widget or token gets a `@UseCase` under `lib/widgetbook/use_cases/` (a widget gets two: `Playground`, one instance with a knob per parameter, and `States`, a grid of labelled `ShowcaseTile`s with knobs for what all states share, such as size or surface; no use case per variant), then `make widgetbook_build` (from `packages/ui_kit`). It provides `material_ui`'s theme and localizations through its own addons, not Widgetbook's `MaterialThemeAddon`, and hosts each use case on its own `Navigator`.
- `packages/ui_kit_form_bloc/` — ui_kit form widgets bound to `stx_flutter_form_bloc` blocs (see `README.md` there). Single entry point `package:ui_kit_form_bloc/ui_kit_form_bloc.dart`. Fields: `TextInputFormField` / `TextAreaFormField` (`TextFieldBloc`), `CheckboxFormField` / `SwitchFormField` (`BooleanFieldBloc`), `RadioGroupFormField<T>` / `SingleDropdownFormField<T>` (`SelectFieldBloc<T>`), `CheckboxGroupFormField<T>` / `MultiDropdownFormField<T>` (`MultiSelectFieldBloc<T>`); each wraps its ui_kit widget in `AppFieldOuterDecorator` (`labelText`, `helperText`, error, required mark from the bloc; `CheckboxFormField` / `SwitchFormField` show the required mark after their `title`) and is disabled while the bloc is disabled or read-only. Also `FormSubmitButton` (full-width `AppButton` showing the form's loading state) and `CustomFormBlocListener` (error toast titled `AppUiLocalizations.somethingWentWrong` on failure unless `onFailure` is given). `FieldErrorScope` maps a field bloc's error to the shown text: the app mounts one in `MaterialApp.builder` that decodes `FieldError` codes and localizes them; without it the raw error is shown. The package knows nothing of the app (no slang, no `FieldError`).
- `packages/storage/` — Key-value `Storage` interface (`storage`) with `SecureStorage` (`secure_storage`, flutter_secure_storage) and `PersistentStorage` (`persistent_storage`, shared_preferences) implementations
- `packages/app_lints/` — Analyzer plugin (`analysis_server_plugin`, pure Dart) with the project's lint rules; see Linting. `analysis_server_plugin` and `analyzer` are pinned to the exact versions matching the root `analyzer` override.

## Code Generation Conventions

- Models use `@freezed` with `@JsonSerializable` — define in `.dart`, generated code in `.freezed.dart` and `.g.dart`
- BLoC states/events use `@freezed` sealed unions
- Routes use `@AutoRouterConfig` and `@RoutePage()` annotations — generated in `router.gr.dart`
- DI uses `@injectable`/`@singleton`/`@lazySingleton` annotations with optional `scope:` parameter — generated in `injector.config.dart`
- Assets/colors/fonts generated by flutter_gen into `lib/presentation/theme/`
- `build.yaml` restricts each generator to file-name patterns (e.g. freezed: `lib/data/models/**`, `lib/domain/models/**`, `lib/presentation/**_bloc.dart|_event.dart|_cubit.dart`; injectable: `lib/data/repositories/**`, `lib/data/services/**`, `lib/presentation/**_bloc.dart|_cubit.dart`; routes: `lib/presentation/**_screen.dart`). Name files accordingly or codegen won't pick them up.
- `packages/app_api` has its own build: run `make build_data` (build_runner inside that package) after changing its models/services. `packages/ui_kit` too: run `make build_ui_kit` after changing a `ThemeExtension` (generates `*.tailor.dart`). `packages/api_client` has no codegen.

## Repository Patterns

Repositories extend `RepositoryBase<T>` (single value) or `ListRepositoryBase<T>` (collection) from `stx_repository`. The `load()` method handles caching — it skips the fetch if `isDataLoaded` is true unless `refresh: true` is passed.

**Common mixin combinations for list repositories:**
```dart
@lazySingleton
class PostsRepository extends ListRepositoryBase<Post>
    with DisposableRepositoryMixin, StreamRepositoryMixin {
  @override
  bool equals(Post a, Post b) => a.id == b.id;

  @override
  @disposeMethod
  Future<void> close() => super.close();
}
```

`UserRepository.emit()` overrides the base to keep the `UserData` singleton in sync. App-scoped repositories use `@LazySingleton(scope: 'app')`.

## BLoC Patterns

**Standard list screen** uses `NetworkListBloc<T, S>` from `stx_bloc_base`:
```dart
typedef PostsState = NetworkListState<Post>;

@injectable
class PostsBloc(final PostsRepository _postsRepository)
    extends NetworkListBloc<Post, PostsState> {
  this : super(const NetworkListState(data: []));

  @override
  FutureOr<List<Post>> onLazyLoad() => _postsRepository.getPosts();

  @override
  Future<List<Post>> onLoadAsync() async =>
      await _postsRepository.getPosts(refresh: true);
}
```

**Single-value screen** uses `NetworkBloc<T, S>` — e.g., `UserBloc` (`@singleton`) extends `NetworkBloc<UserProfile, UserState>`.

**Form screen** uses `FormBloc<SuccessType, ErrorType>` from `stx_flutter_form_bloc` with field blocs (`TextFieldBloc`, `BooleanFieldBloc`, `SelectFieldBloc`, `MultiSelectFieldBloc`) rendered by `ui_kit_form_bloc` fields. Field validators live in `lib/presentation/utils/validation/field_validators.dart` and return `FieldError` codes, which the app's `FieldErrorScope` localizes. Form BLoCs support `@factoryParam` for edit mode — e.g., `PostFormBloc(@factoryParam Post? initial)` injected with `getIt<PostFormBloc>(param1: post)`.

**Auth/complex state machines** use custom `@freezed` sealed unions:
```dart
@freezed
sealed class SessionState with _$SessionState {
  const factory({@Default(AuthStatus.initial) AuthStatus authStatus}) = _SessionState;
  factory authenticated() => const SessionState(authStatus: .authenticated);
}
```

BLoC instances are `@injectable` (factory — new instance per injection). Repositories are `@lazySingleton`. `UserBloc` is `@singleton` (shared across user scope).

## Screen / Route Pattern

Screens annotated with `@RoutePage()` implement `AutoRouteWrapper` to inject their BLoC:
```dart
@RoutePage()
class PostsScreen extends StatelessWidget implements AutoRouteWrapper {
  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PostsBloc>()..lazyLoad(),
      child: this,
    );
  }
}
```

After adding a new `@RoutePage()` screen, register it in `lib/presentation/router/router.dart` and run `make build`.

## Theme / Design System

The app has no theme of its own: it uses `ui_kit` (see Local Packages). `MaterialApp` gets `AppTheme.light` / `AppTheme.dark` (`fontFamily: FontFamily.poppins`) and `themeMode` from `ThemeCubit` (app scope, `ThemeMode.system` until the user picks one in Settings via `ThemeSwitch`; persisted by `ThemeRepository` in `PersistentStorage`). `lib/presentation/theme/` holds only flutter_gen output (`Assets`, `FontFamily`).

**Access pattern:** `context.theme.colorsTheme.primary`, `context.theme.typographyTheme.bodyLg`, `context.theme.shadowsTheme.sm`; spacing, radii and sizes from `AppSpacing`, `AppInsets`, `AppRadius`, `AppIconSize`; icons from `AppIcons`. Import `package:ui_kit/ui_kit.dart`.

**App widgets on top of ui_kit** (`lib/presentation/widgets/`): `ErrorView` (message + retry), `MenuButton` (app bar action opening the end drawer). Form fields, `FormSubmitButton` and `CustomFormBlocListener` come from `ui_kit_form_bloc` (see Local Packages). `showSignOutDialog` (`screens/main/widgets/`) confirms sign-out with a destructive `AppDialog`.

## Exception Handling

**Exception hierarchy:**
- `AppException` (`lib/core/exceptions/`) — base exception with `String? message`
- `ConfigException extends AppException` (`lib/core/exceptions/`) — thrown by `AppConfig.parse` on missing or invalid config
- `ApiException` (`packages/api_client`) — thrown by `ApiClient`; has `ApiExceptionType` enum (noConnection, timeout, cancelled, badCertificate, badRequest, unauthorized, forbidden, notFound, tooManyRequests, clientError, serviceUnavailable, serverError, unknown), `int? statusCode` and `message` (read from the response body's `message`/`error` when present)

**Flow:** `DioException` → `DioApiClient._guard()` → `ApiExceptionMapper.fromDioException()` (returns an `ApiException` carried in `DioException.error` as is; types any `DioException` with a response by its status code) → `ApiException` → BLoC `addError(e, stackTrace)` → `SimpleBlocObserver.onError()` → `logger.logError()`

**Session:** `AuthRepository` goes through `SessionService` (`app_api`), which maps the backend's `TokenResponse` to `api_client`'s `AuthToken`, calls `AuthSession.start(token)` / `clear()` and exposes `AuthSession.onStatusChanged`. `DioAuthSession` is passed to `DioApiClient(authSession:)`; before each request it checks the JWT `exp` claim (`TokenHelper.isExpired`, 30 s leeway); an expired token or a 401 calls its `tokenRefresher` (`AuthTokenRefresher.refresh` in `app_api`, sent through a client without the session). A returned token is stored and the request is sent or retried with it. A rejected refresh (`ApiException` of type `badRequest`, `unauthorized`, `forbidden`, `notFound` or `clientError`) or a missing refresher throws `RevokeTokenException` → auth status emits `unauthenticated` → `SessionBloc` navigates to Login; a request refreshed before sending goes out without a token, and a request whose 401 led there fails with an `unauthorized` `ApiException`. Any other refresh error fails the request (with the refresher's `ApiException`, or an `unknown` one wrapping any other error) and keeps the session; inside Fresh's `refreshToken` only a `RevokeTokenException` logs out and only a `DioException` fails the request cleanly. The token goes only to the origin (scheme, host and port) of the client's base URL: a request to any other origin is sent without it, and a 401 from there neither refreshes the token nor ends the session.

## Logger

Abstract `Logger` interface (`lib/core/logger/logger.dart`) with methods: `init`, `registerUser`, `log`, `logInfo`, `logWarning`, `logError`. `MultiLogger` (`lib/data/services/logger/`) fans out to multiple implementations. `ConsoleLogger` is added only when `config.enableConsoleLogs` is true (debug builds). Add new loggers (e.g., Crashlytics) to the `MultiLogger` list in `_initializeLogger()`.

## Code Style

`use_primary_constructors` is enabled (root, `api_client`, `app_api` and `stx_repository`). Write classes like:

```dart
class const MainWrapperScreen({super.key}) extends StatefulWidget { ... }
class HttpInterceptor(final Logger _logger) extends Interceptor { ... }
class ChatsBloc(final ChatsRepository _repo) extends Bloc<ChatsEvent, ChatsState> {
  this : super(const ChatsState()) { on<_Load>(_load); }   // initializer list + body
}
class LoggerService._() extends Logger { ... }               // private primary ctor
class MockDio extends Mock implements Dio;                   // empty body
```

In `build`, read theme tokens and localizations once at the top, never inline in the tree; unpack several with a record:

```dart
final theme = context.theme;
final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);
final localizations = AppUiLocalizations.of(context);
```

Style resolvers (e.g. `_PlainStyle.resolve`) may take `ThemeData` and unpack it the same way at their top.

A widget's own tuning values (a box size, a max line count, a width factor) are local `const`s in the method that uses them (`const dimension = 40.0;`), not `static const` fields. A `static const` is only for a value read by another class or member, or part of the public API (`PostFormBloc.descriptionMaxLength`).

**Sizing a box, in this order:**
1. **Let the content size it.** A box around an icon or text is its content plus padding: `Padding(padding: .all(AppSpacing.inlineTight), child: Icon(size: AppIconSize.md))`, not `Container(width: 36, height: 36)`. If the number is needed elsewhere, compute it from the same tokens (`AppIconSize.md + AppSpacing.inlineTight * 2`), so retuning a token resizes the box. Layout widgets (`Expanded`, `AspectRatio`, `ConstrainedBox`) beat fixed sizes too.
2. **The second time a look appears, make it a ui_kit component**, not a token: its sizes go into a size enum in its style file, built from tokens (`AppIconTileSize`: icon size, padding, radius; `dimension` is derived). Screens then pick `size: .sm`, never a number. Before drawing a tinted icon box, avatar-like circle or similar, look for an existing component (`AppIconTile`, `AppAvatar`).
3. **Only a truly unique value** that no token and no content explains (a tab track height, a bar inset) stays a named local `const` (above).

**Tokens and components are for what is shared, not for what is unusual.** A decoration that one feature widget draws (`ChatCard`'s layered shadows, its unread border tint) stays in that widget, as a named local value or a private helper (`_shadows`), even if it is elaborate: a theme token or a ui_kit component used by a single widget only grows the theme. It moves to ui_kit the second time it is needed (rule 2). Generic UI pieces with an obvious second use (a count badge, an avatar's status dot, a close button) go to ui_kit from the start.

Prefer dot shorthands where the context type is known: `emit(state.copyWith(status: .loading))`, `padding: const .all(8)`, `mainAxisSize: .min`, switch arms `.badResponse => ...`.

## Linting

Uses `very_good_analysis` with relaxed rules: no required doc comments, no sort pub dependencies, no sort constructors first. Excluded from analysis: generated files (`*.g.dart`, `*.freezed.dart`, `*.config.dart`, `*.gen.dart`), `build/` and platform folders.

**Design-system rules (`app_lints`):** an analyzer plugin with six rules: `avoid_raw_colors` (`Color(...)`, `Colors.*`, `CupertinoColors.*`, `AppColors.*`), `avoid_raw_text_styles` (`TextStyle(...)`), `avoid_material_icons` (`Icons.*`, `CupertinoIcons.*`, `FontAwesomeIcons.*`), `avoid_raw_dimensions` (non-zero literals in `EdgeInsets*`, `BorderRadius*`, `Radius`, `SizedBox` width/height/dimension, `Icon` size; the correction names the token by position: insets and childless-`SizedBox` gaps → `AppSpacing`/`AppInsets`, radii → `AppRadius`, icons → `AppIconSize`, a `SizedBox` with a child → a size owned by its component), `avoid_raw_motion` (`Duration(...)` literals, `Curves.*`) and `prefer_ui_kit_widgets` (Material and Cupertino widgets and functions ui_kit replaces; the message names the replacement). The root, `ui_kit`, `ui_kit/widgetbook` and `ui_kit_form_bloc` have `app_lints` as a dev dependency and `include: package:app_lints/app_lints.yaml`, which declares the plugin and switches the rules on or off (all **on**, severity `info`). Scope is decided by the file's `package:` URI (`lib/src/file_scope.dart`): the app's `lib/` gets all rules (`avoid_raw_motion` only under `presentation/`), `ui_kit/lib/src/theme/` none, the rest of `ui_kit` the token rules but not `prefer_ui_kit_widgets`, widgetbook and `ui_kit_form_bloc` all, tests none. Policy: when no token fits, add one to `ui_kit`, never an `// ignore:`; deriving from a token (`withValues`, `copyWith`, `AppSpacing.stack * 2`) is fine. Spacing is picked by role, not number: `AppSpacing` / `AppInsets` map roles onto the raw scale `AppSpacingScale` (`lib/src/theme/app_spacing_scale.dart`), which ui_kit does not export and uses only for its own components' padding; a new kind of gap is a new role, never a new number. Spacing inside one app widget that no role describes (badge padding, a tab track inset) is a named constant in that widget (see Code Style). `AppSpacing` is only for insets and gaps; a box's width or height lives with the component that draws it: a size enum in its style file (`AppButtonSize.height`, `AppAvatarSize.dimension`) or a named constant in the widget (`dimension`, `tabHeight`), never a spacing token; where it can, the size is content plus padding rather than a fixed number (see Code Style, Sizing a box). `prefer_ui_kit_widgets` covers only global components (buttons, inputs, selection controls, progress indicators, dialogs, sheets, toasts, bottom navigation): a new ui_kit widget of that kind adds what it replaces to `PreferUiKitWidgets` in the same change; building blocks (`AppCard`, `AppListItem`, `AppAvatar`, `AppIconTile`, `AppBadge`) do not, so `Card`, `ListTile` and `CircleAvatar` stay allowed. Restart the analysis server after changing the plugin or `app_lints.yaml`.

**Import sorting:** `tidy_imports`, run only from the root (config in the `tidy_imports:` block of the root `pubspec.yaml`), covers `packages/*` too; packages have no config of their own. `package:ui_kit/` imports form their own tier after other packages, then `package:ui_kit_form_bloc/` its own. The pre-commit hook rejects commits with unsorted imports. Generated files and `.dart_tool/` are ignored.
