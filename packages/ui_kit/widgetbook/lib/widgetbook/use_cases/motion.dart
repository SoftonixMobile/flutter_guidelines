import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

@widgetbook.UseCase(
  name: 'Curves & durations',
  type: AppCurves,
  path: '[Foundations]/Tokens',
)
Widget buildMotion(BuildContext context) {
  final durations = {
    'fast': AppDurations.fast,
    'normal': AppDurations.normal,
    'slow': AppDurations.slow,
  };
  final durationName = context.knobs.object.dropdown(
    label: 'Duration',
    options: durations.keys.toList(),
    initialOption: 'slow',
  );

  return _MotionDemo(duration: durations[durationName]!);
}

class const _MotionDemo({
  required final Duration duration,
}) extends StatelessWidget {
  static const double _trackHeight = 40;

  static const Map<String, Curve> _curves = {
    'standard': AppCurves.standard,
    'emphasized': AppCurves.emphasized,
    'decelerate': AppCurves.decelerate,
    'enter': AppCurves.enter,
    'exit': AppCurves.exit,
  };

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorsTheme;

    return ValueBuilder(
      initialValue: false,
      builder: (context, isEnd, onChanged) {
        return ShowcasePage(
          children: [
            Align(
              alignment: .centerLeft,
              child: AppButton.primary(
                label: 'Play (${duration.inMilliseconds} ms)',
                leading: const Icon(AppIcons.chevronRight),
                onPressed: () => onChanged(!isEnd),
              ),
            ),
            for (final MapEntry(key: name, value: curve) in _curves.entries)
              ShowcaseSection(
                title: name,
                child: Container(
                  height: _trackHeight,
                  decoration: BoxDecoration(
                    color: colors.surfaceMuted,
                    borderRadius: const .all(.circular(AppRadius.pill)),
                  ),
                  child: AnimatedAlign(
                    duration: duration,
                    curve: curve,
                    alignment: isEnd ? .centerRight : .centerLeft,
                    child: Container(
                      width: _trackHeight,
                      height: _trackHeight,
                      decoration: BoxDecoration(
                        color: colors.primary,
                        shape: .circle,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
