import 'package:flutter/widgets.dart';

import 'package:ui_kit/ui_kit.dart';

List<AppDropdownItem<T>> dropdownItems<T>({
  required List<T> options,
  required List<T> disabledOptions,
  required String Function(T option) optionLabel,
  String? Function(T option)? optionSupportingText,
  Widget? Function(T option)? optionLeading,
}) {
  return [
    for (final option in options)
      AppDropdownItem(
        value: option,
        label: optionLabel(option),
        supportingText: optionSupportingText?.call(option),
        leading: optionLeading?.call(option),
        isEnabled: !disabledOptions.contains(option),
      ),
  ];
}
