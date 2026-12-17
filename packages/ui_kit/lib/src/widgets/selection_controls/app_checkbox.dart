import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/selection_controls/selection_control_style.dart';
import 'package:ui_kit/src/widgets/selection_controls/selection_control_tile.dart';

class const AppCheckbox({
  super.key,
  required final bool? value,
  final String? title,
  final String? subtitle,
  final bool isRequired = false,
  required final ValueChanged<bool>? onChanged,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Semantics(
        checked: value ?? false,
        mixed: value == null,
        enabled: onChanged != null,
        isRequired: isRequired,
        child: SelectionControlTile(
          title: title,
          subtitle: subtitle,
          isRequired: isRequired,
          onTap: switch (onChanged) {
            final onChanged? => () => onChanged(value != true),
            null => null,
          },
          child: _CheckboxBox(
            value: value,
            isEnabled: onChanged != null,
          ),
        ),
      ),
    );
  }
}

class const _CheckboxBox({
  required final bool? value,
  required final bool isEnabled,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final SelectionControlStyle(
      :fill,
      :border,
      :glyph,
    ) = SelectionControlStyle.resolve(
      theme: context.theme,
      isEnabled: isEnabled,
      isSelected: value != false,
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
        borderRadius: const .all(.circular(AppRadius.xs)),
      ),
      child: AnimatedSwitcher(
        duration: duration,
        child: switch (value) {
          false => const SizedBox.shrink(),
          final value => Icon(
            value == true ? AppIcons.check : AppIcons.remove,
            key: ValueKey(value),
            size: AppIconSize.sm,
            color: glyph,
          ),
        },
      ),
    );
  }
}
