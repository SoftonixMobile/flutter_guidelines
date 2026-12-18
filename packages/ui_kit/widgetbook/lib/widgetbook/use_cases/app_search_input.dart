import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

const _tileWidth = 320.0;

@widgetbook.UseCase(name: 'Playground', type: AppSearchInput)
Widget buildAppSearchInputPlayground(BuildContext context) {
  final hint = context.knobs.stringOrNull(
    label: 'Hint (null uses the localized "Search")',
  );
  final isEnabled = context.knobs.boolean(
    label: 'Enabled',
    initialValue: true,
  );
  final theme = context.theme;
  final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

  return ValueBuilder(
    initialValue: '',
    builder: (context, query, onChanged) {
      return ShowcaseCenter(
        child: Column(
          crossAxisAlignment: .stretch,
          spacing: AppSpacing.group,
          children: [
            AppSearchInput(
              hintText: hint,
              decoration: AppFieldDecoration(isEnabled: isEnabled),
              onChanged: onChanged,
            ),
            Text(
              'onChanged: "$query"',
              style: typography.bodySm.withColor(colors.textSecondary),
            ),
          ],
        ),
      );
    },
  );
}

@widgetbook.UseCase(name: 'States', type: AppSearchInput)
Widget buildAppSearchInputStates(BuildContext context) {
  final hint = context.knobs.stringOrNull(
    label: 'Hint (null uses the localized "Search")',
  );
  final text = context.knobs.string(
    label: 'Filled text',
    initialValue: 'Paris',
  );

  Widget field({bool isFilled = false, bool isEnabled = true}) {
    return TextControllerBuilder(
      key: ValueKey(isFilled ? text : null),
      text: isFilled ? text : '',
      builder: (context, controller) => AppSearchInput(
        controller: controller,
        hintText: hint,
        decoration: AppFieldDecoration(isEnabled: isEnabled),
      ),
    );
  }

  return ShowcasePage(
    children: [
      ShowcaseWrap(
        children: [
          ShowcaseTile(label: 'Default', width: _tileWidth, child: field()),
          ShowcaseTile(
            label: 'Filled',
            width: _tileWidth,
            child: field(isFilled: true),
          ),
          ShowcaseTile(
            label: 'Disabled',
            width: _tileWidth,
            child: field(isEnabled: false),
          ),
          ShowcaseTile(
            label: 'Disabled filled',
            width: _tileWidth,
            child: field(isEnabled: false, isFilled: true),
          ),
        ],
      ),
    ],
  );
}
