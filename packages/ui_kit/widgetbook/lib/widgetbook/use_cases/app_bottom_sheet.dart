import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

@widgetbook.UseCase(name: 'Playground', type: AppBottomSheet)
Widget buildAppBottomSheetPlayground(BuildContext context) {
  final title = context.knobs.stringOrNull(
    label: 'Title',
    initialValue: 'Filters',
  );
  final hasHeader = context.knobs.boolean(
    label: 'Header (search)',
    initialValue: true,
  );
  final hasFooter = context.knobs.boolean(
    label: 'Footer (actions)',
    initialValue: true,
  );
  final itemCount = context.knobs.int.slider(
    label: 'Items',
    initialValue: 6,
    min: 1,
    max: 40,
  );
  final hasFixedHeight = context.knobs.boolean(
    label: 'hasFixedHeightWithKeyboard (shown sheet only)',
  );
  final colors = context.theme.colorsTheme;
  final sheet = _FiltersSheet(
    title: title,
    hasHeader: hasHeader,
    hasFooter: hasFooter,
    itemCount: itemCount,
    hasFixedHeight: hasFixedHeight,
  );

  return Column(
    crossAxisAlignment: .stretch,
    children: [
      Padding(
        padding: AppInsets.page,
        child: Builder(
          builder: (context) => Align(
            alignment: .centerLeft,
            child: AppButton.primary(
              label: 'Open as bottom sheet',
              onPressed: () => unawaited(
                showAppBottomSheet<void>(
                  context: context,
                  routeName: 'ShowcaseBottomSheet',
                  builder: (context) => sheet,
                ),
              ),
            ),
          ),
        ),
      ),
      Expanded(
        child: ColoredBox(
          color: colors.scrim,
          child: Align(
            alignment: .bottomCenter,
            child: Material(
              color: colors.surface,
              clipBehavior: .antiAlias,
              shape: const RoundedRectangleBorder(
                borderRadius: .vertical(top: .circular(AppRadius.xl)),
              ),
              child: _FiltersSheet(
                title: title,
                hasHeader: hasHeader,
                hasFooter: hasFooter,
                itemCount: itemCount,
                hasFixedHeight: false,
              ),
            ),
          ),
        ),
      ),
    ],
  );
}

class const _FiltersSheet({
  required final String? title,
  required final bool hasHeader,
  required final bool hasFooter,
  required final int itemCount,
  required final bool hasFixedHeight,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AppBottomSheet(
      title: title,
      hasFixedHeightWithKeyboard: hasFixedHeight,
      header: hasHeader ? const AppSearchInput() : null,
      footer: hasFooter
          ? Row(
              spacing: AppSpacing.inline,
              children: [
                Expanded(
                  child: AppButton.secondary(
                    label: 'Reset',
                    size: .lg,
                    onPressed: () => Navigator.maybePop(context),
                  ),
                ),
                Expanded(
                  child: AppButton.primary(
                    label: 'Apply',
                    size: .lg,
                    onPressed: () => Navigator.maybePop(context),
                  ),
                ),
              ],
            )
          : null,
      child: ValueBuilder<Set<int>>(
        initialValue: const {0},
        builder: (context, selected, onChanged) {
          return Column(
            crossAxisAlignment: .stretch,
            spacing: AppSpacing.group,
            children: [
              for (var i = 0; i < itemCount; i++)
                AppCheckbox(
                  title: 'Option ${i + 1}',
                  value: selected.contains(i),
                  onChanged: (value) => onChanged(
                    value ? {...selected, i} : ({...selected}..remove(i)),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
