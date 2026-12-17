import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/localization/index.dart';
import 'package:ui_kit/src/theme/app_spacing_scale.dart';
import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/buttons/app_button.dart';
import 'package:ui_kit/src/widgets/dropdowns/app_dropdown.types.dart';
import 'package:ui_kit/src/widgets/dropdowns/dropdown_list_item.dart';
import 'package:ui_kit/src/widgets/inputs/app_search_input.dart';
import 'package:ui_kit/src/widgets/sheets/app_bottom_sheet.dart';

class const DropdownSheet<T>({
  super.key,
  required final String? title,
  required final List<T> values,
  required final List<AppDropdownItem<T>> items,
  required final AppDropdownMode mode,
  required final int minSelected,
  required final bool isSearchable,
}) extends StatefulWidget {
  @override
  State<DropdownSheet<T>> createState() => _DropdownSheetState<T>();
}

class _DropdownSheetState<T>() extends State<DropdownSheet<T>> {
  late final Set<T> _draft = {...widget.values};
  String _query = '';

  bool get _isLocked => _draft.length <= widget.minSelected;

  void _onToggle(T value) {
    if (widget.mode == .single) {
      _onSelectSingle(value);
      return;
    }

    if (_draft.contains(value) && !_isLocked) {
      setState(() => _draft.remove(value));
    } else {
      setState(() => _draft.add(value));
    }
  }

  void _onSelectSingle(T value) {
    final isSelected = _draft.contains(value);
    final canClear = !_isLocked;

    Navigator.of(context).pop(
      switch ((isSelected, canClear)) {
        (false, _) => [value],
        (true, true) => <T>[],
        (true, false) => widget.values,
      },
    );
  }

  void _onApply() {
    Navigator.of(context).pop(
      widget.items.map((item) => item.value).where(_draft.contains).toList(),
    );
  }

  void _onQueryChanged(String query) => setState(() => _query = query);

  @override
  Widget build(BuildContext context) {
    final localizations = AppUiLocalizations.of(context);
    final isMultiple = widget.mode == .multiple;

    return AppBottomSheet(
      title: widget.title,
      header: widget.isSearchable
          ? AppSearchInput(onChanged: _onQueryChanged)
          : null,
      footer: isMultiple
          ? AppButton.primary(
              label: localizations.apply,
              onPressed: _draft.length >= widget.minSelected ? _onApply : null,
            )
          : null,
      hasFixedHeightWithKeyboard: widget.isSearchable,
      isScrollable: false,
      child: _DropdownSheetList<T>(
        items: widget.items.where((item) => item.matches(_query)).toList(),
        selected: _draft,
        isLocked: isMultiple && _isLocked,
        onToggle: _onToggle,
      ),
    );
  }
}

class const _DropdownSheetList<T>({
  required final List<AppDropdownItem<T>> items,
  required final Set<T> selected,
  required final bool isLocked,
  required final ValueChanged<T> onToggle,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);
    final localizations = AppUiLocalizations.of(context);

    if (items.isEmpty) {
      return Padding(
        padding: const .symmetric(vertical: AppSpacingScale.lg),
        child: Text(
          localizations.noResults,
          textAlign: .center,
          style: typography.bodyLg.withColor(colors.textSecondary),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      keyboardDismissBehavior: .onDrag,
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.hairline),
      itemBuilder: (context, index) {
        final item = items[index];
        final isSelected = selected.contains(item.value);
        final isEnabled = item.isEnabled && !(isLocked && isSelected);

        return DropdownListItem<T>(
          item: item,
          isSelected: isSelected,
          onPressed: isEnabled ? () => onToggle(item.value) : null,
        );
      },
    );
  }
}
