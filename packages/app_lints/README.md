# app_lints

Analyzer plugin (`analysis_server_plugin`) with the project's lint rules. It
starts with design-system rules: values and widgets come from `ui_kit`, not from
raw literals or Material.

## Enabling

A UI package adds `app_lints` as a dev dependency and includes its options
after its base rules:

```yaml
include:
  - package:very_good_analysis/analysis_options.yaml
  - package:app_lints/app_lints.yaml
```

`lib/app_lints.yaml` declares the plugin and switches each rule on or off.
Restart the analysis server (or the IDE) after changing it or the plugin code.
The root app, `ui_kit`, `ui_kit/widgetbook` and `ui_kit_form_bloc` include it.

## Rules

| Rule | Reports | Use instead |
| --- | --- | --- |
| `avoid_raw_colors` | `Color(...)` and its other constructors, `Colors.*`, `CupertinoColors.*`, `AppColors.*` | `AppColorsTheme` |
| `avoid_raw_text_styles` | `TextStyle(...)` | `AppTypographyTheme` |
| `avoid_material_icons` | `Icons.*`, `CupertinoIcons.*`, `FontAwesomeIcons.*` | `AppIcons` |
| `avoid_raw_dimensions` | number literals other than `0` in `EdgeInsets*`, `BorderRadius*`, `Radius`, `SizedBox` width/height/dimension, `Icon` size | insets and gaps (`SizedBox` without a child): `AppSpacing`, `AppInsets`; radii: `AppRadius`; icons: `AppIconSize`; a `SizedBox` with a child: a size owned by its component (a size enum such as `AppButtonSize`, or a constant in the widget) |
| `avoid_raw_motion` | `Duration(...)` with a literal other than `0`, `Curves.*` | `AppDurations`, `AppCurves` |
| `prefer_ui_kit_widgets` | Material and Cupertino widgets and functions ui_kit replaces (`ElevatedButton`, `TextField`, `showDialog`, `SnackBar`...) | the ui_kit widget named in the message |

Deriving a value from a token is allowed: `withValues(alpha:)`, `copyWith`,
`AppSpacing.stack * 2`. When no token fits, add one to `ui_kit` instead of an
`// ignore:`. `AppSpacing` is only for insets and gaps: a box's size is named
by the component that draws it, so changing it touches that component only.

## Scope

Each rule decides by the file's `package:` URI (`lib/src/file_scope.dart`):

| Location | Token rules | `prefer_ui_kit_widgets` |
| --- | --- | --- |
| app `lib/` | yes; `avoid_raw_motion` only under `presentation/` | yes |
| `ui_kit` `lib/src/theme/` | no: tokens are defined there | no |
| rest of `ui_kit` | yes | no: ui_kit wraps these APIs |
| `ui_kit_form_bloc` | yes | yes |
| `ui_kit_widgetbook` | yes | yes |
| files outside `lib/` (tests) | no | no |

`analysis_server_plugin` and `analyzer` are pinned to the exact versions that
match the root `dependency_overrides` on `analyzer`.
