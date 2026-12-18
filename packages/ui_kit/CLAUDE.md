# ui_kit

Design system. Entry point `package:ui_kit/ui_kit.dart`; code under `lib/src/`. Read the widget's source for its API; this file holds only what the code does not say.

## Theme (`lib/src/theme/`)

- Widgets read colors only from `AppColorsTheme`; the raw `AppColors` palette appears only in theme definitions.
- `AppTheme.light/dark(fontFamily:)` both go through `AppTheme.fromColors`: one `AppColorsTheme` decides the mode, and brightness, shadows, gradients, typography and the Material theme derive from it. A new mode (high contrast, a brand) is one more `AppColorsTheme`.
- `AppSpacing` / `AppInsets` are roles over the raw `AppSpacingScale`, which is not exported and used only for ui_kit's own component padding.
- `AppIcons`: Material + custom SVGs from `assets/icons/`, compiled into the `AppCustomIcons` font by `make icons` (in this package). A new icon also goes into `AppIcons.all`.
- After changing a `ThemeExtension`, run `make build_ui_kit` from the root (generates `*.tailor.dart`).

## Widgets (`lib/src/widgets/`)

- Companion files are `<widget>.<aspect>.dart` (`app_button.style.dart`) only when `<widget>.dart` exists; a file shared by several widgets keeps underscores (`app_field_types.dart`).
- Sizes are enums in the style file built from tokens (`AppButtonSize`, `AppIconTileSize`), never numbers in callers.
- Looks are presets (`variant`, `type`). A static look a single caller needs (radius, border, shadows) goes through an optional `App<X>Style` override with nullable fields and `merge`, laid over the variant's style (`AppCardStyle`; `BorderSide.none` / `const []` clear a value). Add a field only when a caller needs it, and only for components with such a caller: not for state-heavy ones (`AppButton`, selection controls) or sizes. The same override in a second place becomes a variant.
- A new global component (button, input, control, dialog, sheet, toast...) adds what it replaces to `PreferUiKitWidgets` in `app_lints` in the same change.
- Strings come from abstract `AppUiLocalizations`, never `MaterialLocalizations`. A new string goes into `AppUiLocalizations`, the app's `AppUiLocalizationsImpl`, the `resources/langs` JSON files and widgetbook's `ShowcaseUiLocalizations`.
- `liquid_glass_renderer` (glass surfaces) needs `equatable ^2`: the root pubspec overrides it.

Non-obvious behavior:
- Inputs draw through `AppFieldDecorator` with an `AppFieldDecoration`; `FocusNodeStateMixin` for custom inputs. `AppFieldOuterDecorator` adds label, required mark, helper/error text around any field.
- Selection controls and `AppDropdown` are disabled by a `null` `onChanged`. `AppCheckbox` `value: null` = mixed.
- `AppDialogAction(...)` closes the dialog before `onPressed`; `.cancel()` closes; `.submit(...)` does not. First action is primary. `showAppDialog` uses the root navigator by default.
- `AppToaster` is mounted by the app in `MaterialApp.builder`; `context.showToast(...)` returns an `AppToastController`; a new toast replaces the current one.

## Widgetbook (`widgetbook/`)

Own Flutter app (`widgetbook_generator`); run with `make widgetbook`. A new widget gets two `@UseCase`s under `lib/widgetbook/use_cases/`: `Playground` (one instance, a knob per parameter) and `States` (grid of labelled `ShowcaseTile`s, knobs only for what all states share); no use case per variant. A new token gets one too. Then `make widgetbook_build` from `packages/ui_kit`. Theme and localizations come from its own addons, not `MaterialThemeAddon`; each use case has its own `Navigator`.
