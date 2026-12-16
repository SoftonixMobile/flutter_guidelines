import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/selection_controls/selection_control_style.dart';
import 'package:ui_kit/src/widgets/selection_controls/selection_control_tile.dart';

class const AppRadio<T>({
  super.key,
  required final T value,
  required final T? groupValue,
  final String? title,
  final String? subtitle,
  required final ValueChanged<T>? onChanged,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isSelected = value == groupValue;

    return MergeSemantics(
      child: Semantics(
        checked: isSelected,
        inMutuallyExclusiveGroup: true,
        enabled: onChanged != null,
        child: SelectionControlTile(
          title: title,
          subtitle: subtitle,
          onTap: switch (onChanged) {
            final onChanged? => () => onChanged(value),
            null => null,
          },
          child: _RadioCircle(
            isSelected: isSelected,
            isEnabled: onChanged != null,
          ),
        ),
      ),
    );
  }
}

class const _RadioCircle({
  required final bool isSelected,
  required final bool isEnabled,
}) extends StatelessWidget {
  static const double _dotSize = 8;

  @override
  Widget build(BuildContext context) {
    final SelectionControlStyle(
      :fill,
      :border,
      :glyph,
    ) = SelectionControlStyle.resolve(
      theme: context.theme,
      isEnabled: isEnabled,
      isSelected: isSelected,
    );
    const duration = AppDurations.fast;

    return AnimatedContainer(
      duration: duration,
      width: SelectionControlStyle.size,
      height: SelectionControlStyle.size,
      alignment: .center,
      decoration: BoxDecoration(
        color: fill,
        border: .all(color: border),
        shape: .circle,
      ),
      child: AnimatedScale(
        duration: duration,
        curve: AppCurves.emphasized,
        scale: isSelected ? 1 : 0,
        child: AnimatedContainer(
          duration: duration,
          width: _dotSize,
          height: _dotSize,
          decoration: BoxDecoration(
            color: glyph,
            shape: .circle,
          ),
        ),
      ),
    );
  }
}
