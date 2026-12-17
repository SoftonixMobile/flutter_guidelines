import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/localization/index.dart';
import 'package:ui_kit/src/theme/app_spacing_scale.dart';
import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/buttons/app_pressable.dart';
import 'package:ui_kit/src/widgets/dropdowns/app_dropdown.types.dart';

part 'dropdown_tags.layout.dart';

class const DropdownTags<T>({
  super.key,
  required final List<AppDropdownItem<T>> items,
  required final bool isEnabled,
  final ValueChanged<AppDropdownItem<T>>? onRemove,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final layout = _TagsLayout(
      textStyle: context.theme.typographyTheme.bodySm,
      textScaler: MediaQuery.textScalerOf(context),
      textDirection: Directionality.of(context),
      isRemovable: onRemove != null,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final fitCount = layout.visibleCount(
          items,
          maxWidth: constraints.maxWidth,
        );
        final shownCount = fitCount == 0 && items.isNotEmpty ? 1 : fitCount;
        final hiddenCount = items.length - shownCount;

        return Row(
          spacing: _TagsLayout.gap,
          children: [
            ...items.take(shownCount).map(
              (item) {
                final tag = _Tag(
                  item: item,
                  isEnabled: isEnabled,
                  onRemove: item.isEnabled ? onRemove : null,
                );

                return fitCount == 0 ? Flexible(child: tag) : tag;
              },
            ),
            if (hiddenCount > 0)
              _CounterTag(
                count: hiddenCount,
                isEnabled: isEnabled,
              ),
          ],
        );
      },
    );
  }
}

class const _TagBox({
  required final bool isEnabled,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorsTheme;

    return Container(
      padding: _TagsLayout.tagPadding,
      decoration: BoxDecoration(
        color: isEnabled ? colors.primary : colors.grey,
        borderRadius: const .all(.circular(_TagsLayout.radius)),
      ),
      child: child,
    );
  }
}

class const _Tag<T>({
  required final AppDropdownItem<T> item,
  required final bool isEnabled,
  required final ValueChanged<AppDropdownItem<T>>? onRemove,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

    return _TagBox(
      isEnabled: isEnabled,
      child: Row(
        mainAxisSize: .min,
        spacing: _TagsLayout.closeGap,
        children: [
          Flexible(
            child: Text(
              item.fieldLabel,
              maxLines: 1,
              overflow: .ellipsis,
              style: typography.bodySm.withColor(colors.onPrimary),
            ),
          ),
          if (onRemove case final onRemove?)
            _TagClose(
              onPressed: () => onRemove(item),
            ),
        ],
      ),
    );
  }
}

class const _TagClose({
  required final VoidCallback onPressed,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colorsTheme;
    final localizations = AppUiLocalizations.of(context);

    return AppPressable(
      semanticLabel: localizations.remove,
      onPressed: onPressed,
      child: Padding(
        padding: const .all(_TagsLayout.closePadding),
        child: Icon(
          AppIcons.close,
          size: _TagsLayout.closeIconSize,
          color: colors.onPrimary,
        ),
      ),
    );
  }
}

class const _CounterTag({
  required final int count,
  required final bool isEnabled,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

    return _TagBox(
      isEnabled: isEnabled,
      child: Text(
        _TagsLayout.counterLabel(count),
        maxLines: 1,
        style: typography.bodySm.withColor(colors.onPrimary),
      ),
    );
  }
}
