import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

const _tileWidth = 240.0;

/// Indent of the options nested under the "All channels" checkbox.
const double _nestedIndent = 24;

typedef _TextKnobs = ({String? title, String? subtitle});

_TextKnobs _textKnobs(BuildContext context, {required String title}) {
  return (
    title: context.knobs.stringOrNull(label: 'Title', initialValue: title),
    subtitle: context.knobs.stringOrNull(label: 'Subtitle'),
  );
}

@widgetbook.UseCase(name: 'Playground', type: AppCheckbox)
Widget buildAppCheckboxPlayground(BuildContext context) {
  final title = context.knobs.stringOrNull(
    label: 'Title',
    initialValue: 'Accept terms',
  );
  final subtitle = context.knobs.stringOrNull(
    label: 'Subtitle',
    initialValue: 'You can change it later',
  );
  final initial = context.knobs.object.dropdown<bool?>(
    label: 'Initial value',
    options: const [false, true, null],
    initialOption: true,
    labelBuilder: (value) => switch (value) {
      false => 'unchecked',
      true => 'checked',
      null => 'mixed (null)',
    },
  );
  final isRequired = context.knobs.boolean(label: 'Required');
  final isEnabled = context.knobs.boolean(
    label: 'Enabled',
    initialValue: true,
  );

  return ValueBuilder<bool?>(
    key: ValueKey(initial),
    initialValue: initial,
    builder: (context, value, onChanged) {
      return ShowcaseCenter(
        child: AppCheckbox(
          title: title,
          subtitle: subtitle,
          isRequired: isRequired,
          value: value,
          onChanged: isEnabled ? onChanged : null,
        ),
      );
    },
  );
}

@widgetbook.UseCase(name: 'States', type: AppCheckbox)
Widget buildAppCheckboxStates(BuildContext context) {
  final (:title, :subtitle) = _textKnobs(context, title: 'Accept terms');
  const values = <(String, bool?)>[
    ('Unchecked', false),
    ('Checked', true),
    ('Mixed (null)', null),
  ];

  return ShowcasePage(
    children: [
      for (final isEnabled in [true, false])
        ShowcaseSection(
          title: isEnabled ? 'Enabled' : 'Disabled',
          child: ShowcaseWrap(
            children: [
              for (final (label, value) in values)
                ShowcaseTile(
                  label: label,
                  width: _tileWidth,
                  child: ValueBuilder(
                    initialValue: value,
                    builder: (context, value, onChanged) => AppCheckbox(
                      title: title,
                      subtitle: subtitle,
                      value: value,
                      onChanged: isEnabled ? onChanged : null,
                    ),
                  ),
                ),
            ],
          ),
        ),
      const ShowcaseSection(
        title: 'Group',
        description: 'The parent shows the mixed state while some are on.',
        child: _CheckboxGroup(),
      ),
    ],
  );
}

class const _CheckboxGroup() extends StatelessWidget {
  static const _options = ['Email', 'Push', 'SMS'];

  @override
  Widget build(BuildContext context) {
    return ValueBuilder<Set<String>>(
      initialValue: const {'Email'},
      builder: (context, selected, onChanged) {
        final all = switch (selected.length) {
          0 => false,
          final n when n == _options.length => true,
          _ => null,
        };

        return Column(
          crossAxisAlignment: .start,
          spacing: AppSpacing.group,
          children: [
            AppCheckbox(
              title: 'All channels',
              value: all,
              onChanged: (value) => onChanged(value ? {..._options} : {}),
            ),
            for (final option in _options)
              Padding(
                padding: const .only(left: _nestedIndent),
                child: AppCheckbox(
                  title: option,
                  value: selected.contains(option),
                  onChanged: (value) => onChanged(
                    value
                        ? {...selected, option}
                        : ({...selected}..remove(option)),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

@widgetbook.UseCase(name: 'Playground', type: AppRadio)
Widget buildAppRadioPlayground(BuildContext context) {
  final hasSubtitles = context.knobs.boolean(
    label: 'Subtitles',
    initialValue: true,
  );
  final isEnabled = context.knobs.boolean(
    label: 'Enabled',
    initialValue: true,
  );
  const plans = {
    'free': ('Free', 'Up to 3 projects'),
    'pro': ('Pro', 'Unlimited projects'),
    'team': ('Team', 'Shared workspaces and roles'),
  };

  return ValueBuilder<String?>(
    initialValue: 'pro',
    builder: (context, groupValue, onChanged) {
      return ShowcaseCenter(
        child: Column(
          crossAxisAlignment: .stretch,
          spacing: AppSpacing.group,
          children: [
            for (final MapEntry(key: value, value: (title, subtitle))
                in plans.entries)
              AppRadio<String?>(
                title: title,
                subtitle: hasSubtitles ? subtitle : null,
                value: value,
                groupValue: groupValue,
                onChanged: isEnabled ? onChanged : null,
              ),
          ],
        ),
      );
    },
  );
}

@widgetbook.UseCase(name: 'States', type: AppRadio)
Widget buildAppRadioStates(BuildContext context) {
  final (:title, :subtitle) = _textKnobs(context, title: 'Pro');

  return ShowcasePage(
    children: [
      ShowcaseWrap(
        children: [
          for (final isEnabled in [true, false])
            for (final isSelected in [false, true])
              ShowcaseTile(
                label: [
                  if (isSelected) 'Selected' else 'Unselected',
                  if (!isEnabled) 'disabled',
                ].join(' · '),
                width: _tileWidth,
                child: AppRadio(
                  title: title,
                  subtitle: subtitle,
                  value: true,
                  groupValue: isSelected,
                  onChanged: isEnabled ? (_) {} : null,
                ),
              ),
        ],
      ),
    ],
  );
}

@widgetbook.UseCase(name: 'Playground', type: AppSwitch)
Widget buildAppSwitchPlayground(BuildContext context) {
  final title = context.knobs.stringOrNull(
    label: 'Title',
    initialValue: 'Dark mode',
  );
  final subtitle = context.knobs.stringOrNull(label: 'Subtitle');
  final size = context.enumKnob(
    label: 'Size',
    values: AppSwitchSize.values,
    initial: AppSwitchSize.md,
  );
  final isRequired = context.knobs.boolean(label: 'Required');
  final isEnabled = context.knobs.boolean(
    label: 'Enabled',
    initialValue: true,
  );

  return ValueBuilder(
    initialValue: true,
    builder: (context, value, onChanged) {
      return ShowcaseCenter(
        child: AppSwitch(
          title: title,
          subtitle: subtitle,
          size: size,
          isRequired: isRequired,
          value: value,
          onChanged: isEnabled ? onChanged : null,
        ),
      );
    },
  );
}

@widgetbook.UseCase(name: 'States', type: AppSwitch)
Widget buildAppSwitchStates(BuildContext context) {
  final size = context.enumKnob(
    label: 'Size',
    values: AppSwitchSize.values,
    initial: AppSwitchSize.md,
  );
  final title = context.knobs.stringOrNull(label: 'Title');
  final subtitle = context.knobs.stringOrNull(label: 'Subtitle');

  return ShowcasePage(
    children: [
      ShowcaseWrap(
        children: [
          for (final isEnabled in [true, false])
            for (final value in [false, true])
              ShowcaseTile(
                label: [
                  if (value) 'On' else 'Off',
                  if (!isEnabled) 'disabled',
                ].join(' · '),
                width: _tileWidth,
                child: ValueBuilder(
                  initialValue: value,
                  builder: (context, value, onChanged) => AppSwitch(
                    title: title,
                    subtitle: subtitle,
                    size: size,
                    value: value,
                    onChanged: isEnabled ? onChanged : null,
                  ),
                ),
              ),
        ],
      ),
    ],
  );
}
