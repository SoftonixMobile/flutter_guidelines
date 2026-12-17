import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import 'package:ui_kit/ui_kit.dart';

extension ShowcaseKnobsX on BuildContext {
  /// An optional icon from [AppIcons], picked by name.
  IconData? iconKnob({required String label, String? initial}) {
    final name = knobs.object.dropdown<String>(
      label: label,
      options: ['none', ...AppIcons.all.keys],
      initialOption: initial ?? 'none',
    );

    return AppIcons.all[name];
  }

  T enumKnob<T extends Enum>({
    required String label,
    required List<T> values,
    T? initial,
  }) {
    return knobs.object.dropdown<T>(
      label: label,
      options: values,
      initialOption: initial ?? values.first,
      labelBuilder: (value) => value.name,
    );
  }
}
