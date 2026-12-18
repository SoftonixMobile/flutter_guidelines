# ui_kit Widgetbook

[Widgetbook](https://docs.widgetbook.io) catalogue of the `ui_kit` design system: every token and widget, with knobs, in light and dark, English and French, on phone and tablet viewports.

## Run

From `packages/ui_kit` (or `make widgetbook` from the repo root):

```bash
make widgetbook        # macOS: renders the liquid glass buttons
```

VS Code: launch configuration `ui_kit widgetbook`.

## Layout

```
lib/
  main.dart                          runApp(WidgetbookApp())
  widgetbook/
    widgetbook.dart                  WidgetbookApp (@App), addons
    widgetbook.directories.g.dart    generated tree
    widgets/                         canvas, localizations, layout helpers, knobs
    use_cases/<widget>.dart          use cases, one file per widget or token group
```

## Add a use case

1. Add a top-level function to a file under `lib/widgetbook/use_cases/` and annotate it:

   ```dart
   @widgetbook.UseCase(name: 'Playground', type: AppButton)
   Widget buildAppButtonPlayground(BuildContext context) {
     return AppButton(
       label: context.knobs.string(label: 'Label', initialValue: 'Continue'),
       onPressed: () {},
     );
   }
   ```

   The tree follows the widget's folder in `ui_kit/lib/src/` (`widgets/buttons/AppButton`). Tokens go under `path: '[Foundations]'`.
2. Run `make widgetbook_build` (from `packages/ui_kit`). It rewrites `lib/widgetbook/widgetbook.directories.g.dart`; commit it.

Helpers in `lib/widgetbook/widgets/`: `ShowcasePage` / `ShowcaseSection` / `ShowcaseCenter` for layout, `ValueBuilder` to keep a control's value without a bloc, `context.enumKnob` and `context.iconKnob` (over `AppIcons.all`).

## How it is wired

- `ui_kit` is built on `material_ui`, not `flutter/material`. Widgetbook's `MaterialThemeAddon` and default `MaterialApp` use the latter, whose `Theme` and `MaterialLocalizations` ui_kit does not read. So `widgetbook.dart` passes a pass-through `appBuilder` and provides both itself: a generic `ThemeAddon<ThemeData>` with `AppTheme.light()` / `.dark()` in Poppins (the app's font, copied into `assets/fonts/`), and a `LocalizationAddon` with `ShowcaseUiLocalizations.delegates` (Material and Cupertino defaults, which fall back to English, plus an `AppUiLocalizations` in English and French).
- The innermost addon, `UseCaseCanvas`, wraps each use case in a `Material`, an `AppToaster` and a `Navigator` of its own; text and icon defaults come from `AppTheme`, as in the app. Widgetbook's root navigator sits outside the theme and locale addons, so bottom sheets (and dialogs opened with `useRootNavigator: false`) are pushed on this one. The dialog use case calls `showAppDialog(useRootNavigator: false)`.
