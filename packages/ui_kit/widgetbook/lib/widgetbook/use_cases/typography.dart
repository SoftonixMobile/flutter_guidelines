import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

const _sample = 'The quick brown fox jumps over the lazy dog';

Map<String, TextStyle> _styles(AppTypographyTheme typography) => {
  'displayLg': typography.displayLg,
  'displaySm': typography.displaySm,
  'titleLg': typography.titleLg,
  'titleSm': typography.titleSm,
  'bodyLg': typography.bodyLg,
  'bodySm': typography.bodySm,
  'captionLg': typography.captionLg,
  'captionSm': typography.captionSm,
};

@widgetbook.UseCase(
  name: 'Scale',
  type: AppTypographyTheme,
  path: '[Foundations]/Theme',
)
Widget buildTypographyScale(BuildContext context) {
  final theme = context.theme;
  final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

  return ShowcasePage(
    children: [
      for (final MapEntry(key: name, value: style) in _styles(
        typography,
      ).entries)
        Column(
          crossAxisAlignment: .stretch,
          spacing: AppSpacing.text,
          children: [
            ShowcaseCaption(text: name, detail: _describe(style)),
            Text(_sample, style: style.withColor(colors.textPrimary)),
          ],
        ),
    ],
  );
}

@widgetbook.UseCase(
  name: 'Playground',
  type: AppTypographyTheme,
  path: '[Foundations]/Theme',
)
Widget buildTypographyPlayground(BuildContext context) {
  final theme = context.theme;
  final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);
  final styles = _styles(typography);

  final styleName = context.knobs.object.dropdown(
    label: 'Style',
    options: styles.keys.toList(),
    initialOption: 'bodyLg',
  );
  final weight = context.knobs.objectOrNull.dropdown<FontWeight>(
    label: 'Weight (null = style default)',
    options: const [.w300, .w400, .w500, .w600, .w700, .w800, .w900],
    labelBuilder: (weight) => 'w${weight.value}',
  );
  final isSecondary = context.knobs.boolean(label: 'textSecondary');
  final text = context.knobs.string(label: 'Text', initialValue: _sample);

  final style = styles[styleName]!.copyWith(fontWeight: weight);

  return ShowcaseCenter(
    maxWidth: 640,
    child: Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.group,
      children: [
        ShowcaseCaption(text: styleName, detail: _describe(style)),
        Text(
          text,
          style: style.withColor(
            isSecondary ? colors.textSecondary : colors.textPrimary,
          ),
        ),
      ],
    ),
  );
}

String _describe(TextStyle style) {
  final size = style.fontSize;
  final height = style.height;
  final lineHeight = size != null && height != null
      ? ' / ${(size * height).round()}'
      : '';

  return '${size?.round()}$lineHeight · w${style.fontWeight?.value ?? 400}';
}
