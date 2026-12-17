import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/selection_controls/selection_control_tile.dart';

part 'app_switch.style.dart';

class const AppSwitch({
  super.key,
  required final bool value,
  final String? title,
  final String? subtitle,
  final AppSwitchSize size = .md,
  final bool isRequired = false,
  required final ValueChanged<bool>? onChanged,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Semantics(
        toggled: value,
        enabled: onChanged != null,
        isRequired: isRequired,
        child: SelectionControlTile(
          title: title,
          subtitle: subtitle,
          isRequired: isRequired,
          onTap: switch (onChanged) {
            final onChanged? => () => onChanged(!value),
            null => null,
          },
          child: _SwitchTrack(
            size: size,
            value: value,
            isEnabled: onChanged != null,
          ),
        ),
      ),
    );
  }
}

class const _SwitchTrack({
  required final bool value,
  required final AppSwitchSize size,
  required final bool isEnabled,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final _SwitchStyle(
      :track,
      :trackBorder,
      :thumb,
      :thumbBorder,
      :thumbShadows,
    ) = _SwitchStyle.resolve(
      theme: context.theme,
      size: size,
      value: value,
      isEnabled: isEnabled,
    );
    const duration = AppDurations.fast;

    return Stack(
      children: [
        AnimatedContainer(
          duration: duration,
          width: size.trackWidth,
          height: size.trackHeight,
          decoration: BoxDecoration(
            color: track,
            border: .all(color: trackBorder),
            borderRadius: const .all(.circular(AppRadius.pill)),
          ),
        ),
        Positioned.fill(
          child: Padding(
            padding: .all(size.padding),
            child: AnimatedAlign(
              duration: duration,
              curve: AppCurves.emphasized,
              alignment: value ? .centerRight : .centerLeft,
              child: AnimatedContainer(
                duration: duration,
                width: size.thumbSize,
                height: size.thumbSize,
                decoration: BoxDecoration(
                  color: thumb,
                  border: .all(color: thumbBorder),
                  shape: .circle,
                  boxShadow: thumbShadows,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
