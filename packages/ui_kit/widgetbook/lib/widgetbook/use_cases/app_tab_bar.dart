import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

const _tabs = ['Chats', 'Posts', 'Archive', 'Groups'];

@widgetbook.UseCase(name: 'Playground', type: AppTabBar)
Widget buildAppTabBarPlayground(BuildContext context) {
  final count = context.knobs.int.slider(
    label: 'Tabs',
    initialValue: 2,
    min: 2,
    max: _tabs.length,
  );
  final label = context.knobs.string(
    label: 'First tab label',
    initialValue: 'Chats',
  );
  final tabs = [label, ..._tabs.skip(1).take(count - 1)];

  return ValueBuilder(
    key: ValueKey(count),
    initialValue: 0,
    builder: (context, index, onChanged) {
      return Center(
        child: AppTabBar(
          tabs: tabs,
          currentIndex: index,
          onChanged: onChanged,
        ),
      );
    },
  );
}

@widgetbook.UseCase(name: 'States', type: AppTabBar)
Widget buildAppTabBarStates(BuildContext context) {
  const width = 360.0;

  return ShowcasePage(
    children: [
      ShowcaseSection(
        title: 'Selection',
        description:
            'The selected tab sits on a raised surface pill with primary '
            'text; the others are secondary text on the muted track.',
        child: ShowcaseWrap(
          children: [
            for (final (label, count, index) in [
              ('2 tabs, first', 2, 0),
              ('2 tabs, last', 2, 1),
              ('4 tabs, middle', 4, 2),
            ])
              ShowcaseTile(
                label: label,
                width: width,
                child: AppTabBar(
                  tabs: _tabs.take(count).toList(),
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
