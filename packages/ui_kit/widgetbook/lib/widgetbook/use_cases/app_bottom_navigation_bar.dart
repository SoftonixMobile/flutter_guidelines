import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

const _items = [
  AppBottomNavigationItem(icon: AppIcons.dashboard, label: 'Dashboard'),
  AppBottomNavigationItem(icon: AppIcons.message, label: 'Messages'),
  AppBottomNavigationItem(icon: AppIcons.search, label: 'Search'),
  AppBottomNavigationItem(icon: AppIcons.info, label: 'About'),
  AppBottomNavigationItem(icon: AppIcons.settings, label: 'Settings'),
];

@widgetbook.UseCase(name: 'Playground', type: AppBottomNavigationBar)
Widget buildAppBottomNavigationBarPlayground(BuildContext context) {
  final count = context.knobs.int.slider(
    label: 'Items',
    initialValue: 3,
    min: 2,
    max: _items.length,
  );
  final label = context.knobs.string(
    label: 'First item label',
    initialValue: 'Dashboard',
  );
  final icon = context.iconKnob(
    label: 'First item icon',
    initial: 'dashboard',
  );
  final activeIcon = context.iconKnob(label: 'First item active icon');
  final items = [
    AppBottomNavigationItem(
      icon: icon ?? AppIcons.dashboard,
      activeIcon: activeIcon,
      label: label,
    ),
    ..._items.skip(1).take(count - 1),
  ];

  return ValueBuilder(
    key: ValueKey(count),
    initialValue: 0,
    builder: (context, index, onChanged) {
      return Align(
        alignment: .bottomCenter,
        child: AppBottomNavigationBar(
          items: items,
          currentIndex: index,
          onChanged: onChanged,
        ),
      );
    },
  );
}

@widgetbook.UseCase(name: 'States', type: AppBottomNavigationBar)
Widget buildAppBottomNavigationBarStates(BuildContext context) {
  const width = 360.0;

  return ShowcasePage(
    children: [
      ShowcaseSection(
        title: 'Selection',
        description:
            'The selected item is primary, the others secondary text. '
            'Every label is always shown.',
        child: ShowcaseWrap(
          children: [
            for (final (label, count, index) in [
              ('3 items, first', 3, 0),
              ('3 items, last', 3, 2),
              ('5 items, middle', 5, 2),
            ])
              ShowcaseTile(
                label: label,
                width: width,
                child: AppBottomNavigationBar(
                  items: _items.take(count).toList(),
                  currentIndex: index,
                  onChanged: (_) {},
                ),
              ),
          ],
        ),
      ),
    ],
  );
}
