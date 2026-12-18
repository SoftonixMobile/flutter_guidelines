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
- `packages/ui_kit/` — Design system (see Theme / Design System). Rules for working inside it: `packages/ui_kit/CLAUDE.md`.
- `packages/ui_kit_form_bloc/` — ui_kit fields bound to `stx_flutter_form_bloc` field blocs (`TextInputFormField`, `CheckboxFormField`, `SingleDropdownFormField<T>`...; see its `README.md`), plus `FormSubmitButton` and `CustomFormBlocListener` (error toast on failure unless `onFailure`). Knows nothing of the app: `FieldErrorScope`, mounted by the app in `MaterialApp.builder`, localizes `FieldError` codes.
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

**Access pattern:** `context.theme.colorsTheme` / `.typographyTheme` / `.shadowsTheme` / `.gradientsTheme`; static `AppSpacing` (gap roles), `AppInsets` (padding roles), `AppRadius`, `AppBorderWidth`, `AppIconSize`, `AppDurations`, `AppCurves`; icons from `AppIcons`. Import `package:ui_kit/ui_kit.dart`.

**Before drawing anything, look for an `App*` widget** in `packages/ui_kit/lib/src/widgets/` (or Widgetbook: `make widgetbook`). Overlays: `showAppDialog`, `showAppBottomSheet`, `context.showToast(...)` (the `AppToaster` host is mounted in `MaterialApp.builder`). ui_kit strings come from `AppUiLocalizations`, implemented by the app's `AppUiLocalizationsImpl` (slang).

**App widgets** (`lib/presentation/widgets/`): `ErrorView` (message + retry), `MenuButton` (opens the end drawer). `showSignOutDialog` (`screens/main/widgets/`).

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
1. **Content plus padding:** `Padding(padding: .all(AppSpacing.inlineTight), child: Icon(size: AppIconSize.md))`, not `Container(width: 36, height: 36)`. Need the number elsewhere? Compute it from the same tokens. Layout widgets (`Expanded`, `AspectRatio`, `ConstrainedBox`) beat fixed sizes.
2. **Second time a look appears → ui_kit component** with a size enum in its style file (`AppIconTileSize`); screens pick `size: .sm`, never a number.
3. **Truly unique value** (a tab track height) → named local `const`.

**Tokens and components are for what is shared, not for what is unusual.** A decoration only one feature widget draws (`ChatCard`'s layered shadows) stays in that widget as a local value or private helper; it moves to ui_kit the second time it is needed. Generic pieces with an obvious second use (a count badge, a close button) go to ui_kit from the start.

Prefer dot shorthands where the context type is known: `emit(state.copyWith(status: .loading))`, `padding: const .all(8)`, `mainAxisSize: .min`, switch arms `.badResponse => ...`.

## Linting

Uses `very_good_analysis` with relaxed rules: no required doc comments, no sort pub dependencies, no sort constructors first. Excluded from analysis: generated files (`*.g.dart`, `*.freezed.dart`, `*.config.dart`, `*.gen.dart`), `build/` and platform folders.

**Design-system rules (`app_lints`, analyzer plugin, all on at `info`):** `avoid_raw_colors`, `avoid_raw_text_styles`, `avoid_material_icons`, `avoid_raw_dimensions` (literals in insets, radii, `SizedBox`, `Icon` size), `avoid_raw_motion` (`Duration(...)`, `Curves.*`), `prefer_ui_kit_widgets` (Material/Cupertino widgets ui_kit replaces). Enabled via `include: package:app_lints/app_lints.yaml` in the root, `ui_kit`, widgetbook and `ui_kit_form_bloc`; per-file scope in `packages/app_lints/lib/src/file_scope.dart` (tests and `ui_kit/lib/src/theme/` exempt). Restart the analysis server after changing the plugin or `app_lints.yaml`.

Policy:
- No token fits → add one to `ui_kit`, never `// ignore:`. Deriving from a token (`withValues`, `copyWith`, `AppSpacing.stack * 2`) is fine.
- Spacing is picked by role, not number: a new kind of gap is a new role, never a new number. Spacing no role describes inside one app widget is a named constant there.
- `AppSpacing` is only for gaps and insets; widths/heights belong to the component (size enum or local const), never a spacing token.
- `prefer_ui_kit_widgets` covers only global components (buttons, inputs, controls, progress, dialogs, sheets, toasts, bottom nav); building blocks (`AppCard`, `AppListItem`, `AppAvatar`...) don't, so `Card`, `ListTile`, `CircleAvatar` stay allowed.

**Import sorting:** `tidy_imports`, run only from the root (config in the `tidy_imports:` block of the root `pubspec.yaml`), covers `packages/*` too; packages have no config of their own. `package:ui_kit/` imports form their own tier after other packages, then `package:ui_kit_form_bloc/` its own. The pre-commit hook rejects commits with unsorted imports. Generated files and `.dart_tool/` are ignored.
