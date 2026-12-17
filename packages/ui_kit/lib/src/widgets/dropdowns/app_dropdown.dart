import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/buttons/app_pressable.dart';
import 'package:ui_kit/src/widgets/decorators/app_field_decorator.dart';
import 'package:ui_kit/src/widgets/decorators/app_field_types.dart';
import 'package:ui_kit/src/widgets/dropdowns/app_dropdown.types.dart';
import 'package:ui_kit/src/widgets/dropdowns/dropdown_sheet.dart';
import 'package:ui_kit/src/widgets/dropdowns/dropdown_tags.dart';
import 'package:ui_kit/src/widgets/sheets/show_app_bottom_sheet.dart';

class const AppDropdown<T>({
  super.key,
  final List<T> values = const [],
  required final List<AppDropdownItem<T>> items,
  final AppDropdownMode mode = .single,
  final int minSelected = 0,
  final bool isSearchable = false,
  final String? hintText,
  final String? sheetTitle,
  final AppFieldDecoration decoration = const AppFieldDecoration(),
  final ValueChanged<List<T>>? onChanged,
  final VoidCallback? onClosed,
}) extends StatefulWidget {
  @override
  State<AppDropdown<T>> createState() => _AppDropdownState<T>();
}

class _AppDropdownState<T>() extends State<AppDropdown<T>> {
  bool _isOpen = false;

  List<AppDropdownItem<T>> get _selectedItems {
    return [
      for (final value in widget.values)
        ?widget.items.where((item) => item.value == value).firstOrNull,
    ];
  }

  Future<void> _open() async {
    setState(() => _isOpen = true);

    final values = await showAppBottomSheet<List<T>>(
      context: context,
      routeName: 'AppDropdownSheet',
      builder: (_) {
        return DropdownSheet<T>(
          title: widget.sheetTitle ?? widget.hintText,
          items: widget.items,
          values: widget.values,
          mode: widget.mode,
          minSelected: widget.minSelected,
          isSearchable: widget.isSearchable,
        );
      },
    );

    if (!mounted) return;

    setState(() => _isOpen = false);

    if (values != null && !listEquals(values, widget.values)) {
      widget.onChanged?.call(values);
    }

    widget.onClosed?.call();
  }

  void _onRemove(AppDropdownItem<T> item) {
    widget.onChanged?.call(
      widget.values.where((value) => value != item.value).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    final isEnabled = widget.decoration.isEnabled && widget.onChanged != null;
    final decoration = widget.decoration.copyWith(isEnabled: isEnabled);
    final selectedItems = _selectedItems;
    final canRemove = isEnabled && selectedItems.length > widget.minSelected;

    return AppPressable(
      onPressed: isEnabled ? () => unawaited(_open()) : null,
      child: AppFieldDecorator(
        isFocused: _isOpen,
        decoration: decoration.copyWith(
          leading:
              decoration.leading ??
              (widget.mode == .single
                  ? selectedItems.firstOrNull?.leading
                  : null),
          trailing: decoration.trailing ?? const Icon(AppIcons.chevronDown),
        ),
        child: switch ((widget.mode, selectedItems)) {
          (_, []) => Text(
            widget.hintText ?? '',
            maxLines: 1,
            overflow: .ellipsis,
            style: decoration.hintStyle(theme),
          ),
          (.single, [final item, ...]) => Text(
            item.fieldLabel,
            maxLines: 1,
            overflow: .ellipsis,
            style: decoration.textStyle(theme),
          ),
          (.multiple, final items) => DropdownTags<T>(
            items: items,
            isEnabled: isEnabled,
            onRemove: canRemove ? _onRemove : null,
          ),
        },
      ),
    );
  }
}
