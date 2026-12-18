import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

const _tileWidth = 320.0;

const List<AppDropdownItem<String>> _countries = [
  AppDropdownItem(value: 'fr', label: 'France', supportingText: 'FR'),
  AppDropdownItem(value: 'de', label: 'Germany', supportingText: 'DE'),
  AppDropdownItem(value: 'it', label: 'Italy', supportingText: 'IT'),
  AppDropdownItem(value: 'es', label: 'Spain', supportingText: 'ES'),
  AppDropdownItem(value: 'pt', label: 'Portugal', supportingText: 'PT'),
  AppDropdownItem(value: 'nl', label: 'Netherlands', supportingText: 'NL'),
  AppDropdownItem(value: 'be', label: 'Belgium', supportingText: 'BE'),
  AppDropdownItem(value: 'ch', label: 'Switzerland', supportingText: 'CH'),
  AppDropdownItem(value: 'at', label: 'Austria', supportingText: 'AT'),
  AppDropdownItem(value: 'pl', label: 'Poland', supportingText: 'PL'),
  AppDropdownItem(
    value: 'ua',
    label: 'Ukraine',
    supportingText: 'UA',
    isEnabled: false,
  ),
];

const List<AppDropdownItem<String>> _tabs = [
  AppDropdownItem(
    value: 'dashboard',
    label: 'Dashboard',
    leading: Icon(AppIcons.dashboard),
  ),
  AppDropdownItem(
    value: 'messages',
    label: 'Messages',
    leading: Icon(AppIcons.message),
  ),
  AppDropdownItem(
    value: 'settings',
    label: 'Settings',
    leading: Icon(AppIcons.settings),
  ),
];

@widgetbook.UseCase(name: 'Playground', type: AppDropdown)
Widget buildAppDropdownPlayground(BuildContext context) {
  final mode = context.enumKnob(label: 'Mode', values: AppDropdownMode.values);
  final isSearchable = context.knobs.boolean(
    label: 'Searchable',
    initialValue: true,
  );
  // In single mode minSelected only decides whether the value can be cleared.
  final minSelected = mode == .single
      ? (context.knobs.boolean(label: 'Required (minSelected: 1)') ? 1 : 0)
      : context.knobs.int.slider(label: 'minSelected', max: 3);
  final hint = context.knobs.string(
    label: 'Hint',
    initialValue: 'Select a country',
  );
  final hasError = context.knobs.boolean(label: 'Error');
  final isEnabled = context.knobs.boolean(
    label: 'Enabled',
    initialValue: true,
  );

  return ValueBuilder(
    key: ValueKey(mode),
    initialValue: mode == .single ? const ['fr'] : const ['fr', 'de', 'it'],
    builder: (context, values, onChanged) {
      return ShowcaseCenter(
        child: AppFieldOuterDecorator(
          decoration: AppFieldOuterDecoration(
            labelText: 'Country',
            helperText: 'Selected: ${values.join(', ')}',
            errorText: hasError ? 'Pick another country' : null,
          ),
          child: AppDropdown<String>(
            items: _countries,
            values: values,
            mode: mode,
            minSelected: minSelected,
            isSearchable: isSearchable,
            hintText: hint,
            decoration: AppFieldDecoration(
              isEnabled: isEnabled,
              hasError: hasError,
            ),
            onChanged: onChanged,
          ),
        ),
      );
    },
  );
}

@widgetbook.UseCase(name: 'States', type: AppDropdown)
Widget buildAppDropdownStates(BuildContext context) {
  final hint = context.knobs.string(
    label: 'Hint',
    initialValue: 'Select a country',
  );
  final isSearchable = context.knobs.boolean(
    label: 'Searchable',
    initialValue: true,
  );

  Widget dropdown({
    required String label,
    List<AppDropdownItem<String>> items = _countries,
    List<String> initialValues = const [],
    AppDropdownMode mode = .single,
    String? error,
    bool isRequired = false,
    bool isEnabled = true,
  }) {
    return ShowcaseTile(
      label: label,
      width: _tileWidth,
      child: ValueBuilder(
        initialValue: initialValues,
        builder: (context, values, onChanged) => AppFieldOuterDecorator(
          decoration: AppFieldOuterDecoration(
            labelText: 'Label',
            errorText: error,
            isRequired: isRequired,
          ),
          child: AppDropdown<String>(
            items: items,
            values: values,
            mode: mode,
            isSearchable: isSearchable,
            hintText: hint,
            decoration: AppFieldDecoration(
              isEnabled: isEnabled,
              hasError: error != null,
            ),
            onChanged: onChanged,
          ),
        ),
      ),
    );
  }

  return ShowcasePage(
    children: [
      ShowcaseSection(
        title: 'single',
        child: ShowcaseWrap(
          children: [
            dropdown(label: 'Empty'),
            dropdown(label: 'Selected', initialValues: const ['fr']),
            dropdown(
              label: 'Items with icons',
              items: _tabs,
              initialValues: const ['dashboard'],
              isRequired: true,
            ),
            dropdown(label: 'Error', error: 'Pick a country'),
            dropdown(
              label: 'Disabled',
              initialValues: const ['fr'],
              isEnabled: false,
            ),
          ],
        ),
      ),
      ShowcaseSection(
        title: 'multiple',
        child: ShowcaseWrap(
          children: [
            dropdown(label: 'Empty', mode: .multiple),
            dropdown(
              label: 'Selected (tags)',
              mode: .multiple,
              initialValues: const ['fr', 'de', 'it'],
            ),
            dropdown(
              label: 'Error',
              mode: .multiple,
              initialValues: const ['fr'],
              error: 'Pick at least two',
            ),
            dropdown(
              label: 'Disabled',
              mode: .multiple,
              initialValues: const ['fr', 'de'],
              isEnabled: false,
            ),
          ],
        ),
      ),
    ],
  );
}
