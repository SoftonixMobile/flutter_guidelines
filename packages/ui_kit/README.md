# UI Kit

Design tokens and theme shared by the app. Import everything through `package:ui_kit/ui_kit.dart`; put implementation under `lib/src/` and export it from there.

The app depends on it by path (`ui_kit: path: packages/ui_kit`) but does not use it yet: its own theme in `lib/presentation/theme/` has clashing names.

Browse every token and widget in the Widgetbook catalogue: `make widgetbook` (see [widgetbook/README.md](widgetbook/README.md)). A new widget gets a use case there.


## Tokens (`lib/src/theme/`)

| Token | Kind | Values | Usage |
| --- | --- | --- | --- |
| `AppColors` | raw palette | `primary50`–`900`, `grey50`–`900`, `success`, `danger`, `black10`, `black40` | only inside theme factories, never in widgets |
| `AppColorsTheme` | `ThemeExtension` | `primary`, `primarySubtle`, `onPrimary`, `success`, `danger`, `grey`, `background`, `surface`, `surfaceMuted`, `textPrimary`, `textSecondary`, `border`, `shadow` | `context.theme.colorsTheme.primary` |
| `AppTypographyTheme` | `ThemeExtension` (styles from `AppTypography`) | `display`, `title`, `body`, `caption` × `Lg` / `Sm` | `context.theme.typographyTheme.bodySm` |
| `AppShadowsTheme` | `ThemeExtension` | `sm`, `md`, `lg` | `BoxDecoration(boxShadow: context.theme.shadowsTheme.md)` |
| `AppGradients` | static shapes, colors passed in | `primary(start:, end:)`, `fade(color)` | `AppGradients.fade(colors.surface)` |
| `AppSpacing` | `double` | `none` 0, `xxs` 2, `xs` 4, `sm` 8, `md` 12, `lg` 16, `xl` 20, `xl2` 24, `xl3` 32, `xl4` 40, `xl5` 48 | `SizedBox(height: AppSpacing.md)` |
| `AppInsets` | `EdgeInsets` | `page`, `pageHorizontal`, `listItem` | `Padding(padding: AppInsets.page)` |
| `AppRadius` | `double` | `none` 0, `xs` 4, `sm` 8, `md` 12, `lg` 16, `xl` 24, `pill` 999 | `BorderRadius.circular(AppRadius.md)` |
| `AppBorderWidth` | `double` | `hairline` 0.5, `thin` 1, `medium` 1.5, `thick` 2 | `BorderSide(color: colors.border, width: AppBorderWidth.thick)` |
| `AppIcons` | `IconData` | Material icons + custom ones from `assets/icons/` (`flag`) | `Icon(AppIcons.close)` |
| `AppIconSize` | `double` | `xs` 12, `sm` 16, `md` 20, `lg` 24, `xl` 32 | `Icon(icon, size: AppIconSize.md)` |
| `AppDurations` | `Duration` | `fast` 150 ms, `normal` 250 ms, `slow` 400 ms, `toast` 4 s, `debounce` 300 ms | `AnimatedContainer(duration: AppDurations.normal)` |
| `AppCurves` | `Curve` | `standard`, `emphasized`, `decelerate` | `AnimatedContainer(curve: AppCurves.standard)` |

## Extensions

- `BuildContextX`: `context.theme`.
- `ThemeDataX`: `colorsTheme`, `typographyTheme`, `shadowsTheme`, `isLight`, `isDark`.
- `AppColorsThemeX`: `borderSide` (default border), `primaryGradient` (brand gradient).
- `TextStyleX`: chainable weight (`w300`–`w900`), size (`f10`–`f64`), line height in px (`l20`–`l64`, needs a font size) and `withColor`: `typography.bodySm.w600.f16.l24.withColor(colors.textSecondary)`.

## Example

```dart
final theme = context.theme;
final colors = theme.colorsTheme;

Container(
  padding: const .all(AppSpacing.lg),
  decoration: BoxDecoration(
    color: colors.surface,
    borderRadius: .circular(AppRadius.md),
    border: .fromBorderSide(colors.borderSide),
    boxShadow: theme.shadowsTheme.sm,
  ),
  child: Text('Title', style: theme.typographyTheme.titleSm),
);

DecoratedBox(decoration: BoxDecoration(gradient: colors.primaryGradient));

Icon(AppIcons.settings, size: AppIconSize.md, color: colors.textSecondary); // Material
Icon(AppIcons.flag, size: AppIconSize.lg, color: colors.primary); // custom SVG
```

## Icons

Use `AppIcons` everywhere instead of `Icons` (or another icon package) directly: it lists every icon the app uses, named by meaning (`close`, `settings`), so an icon is swapped in one place. Custom icons are SVGs in `assets/icons/`, compiled by `icon_font_generator` into the `AppCustomIcons` font (`assets/fonts/AppCustomIcons.otf` + generated `lib/src/theme/icons/app_custom_icons.g.dart`). Being a font, they take `size` and `color` like any `Icon`.

To add a custom icon:

1. Put the SVG in `assets/icons/`; the file name (snake_case) becomes the icon's name. Draw it on a 24×24 grid with fills only: the font ignores strokes and colors, so outline strokes before exporting.
2. Run `make icons` (from this folder). It rewrites the font and `app_custom_icons.g.dart`; commit both.
3. Add it to `AppIcons`: `static const IconData flag = AppCustomIcons.flag;`.
