import 'package:flutter/widgets.dart';

enum AppDropdownMode() {
  single,
  multiple,
}

class const AppDropdownItem<T>({
  required final T value,
  required final String label,
  final String? selectedLabel,
  final String? supportingText,
  final Widget? leading,
  final bool isEnabled = true,
}) {
  String get fieldLabel => selectedLabel ?? label;

  bool matches(String query) {
    final normalized = query.trim().toLowerCase();

    return normalized.isEmpty ||
        label.toLowerCase().contains(normalized) ||
        (supportingText?.toLowerCase().contains(normalized) ?? false);
  }
}
