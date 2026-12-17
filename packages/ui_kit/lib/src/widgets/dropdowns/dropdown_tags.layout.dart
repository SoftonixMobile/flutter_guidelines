part of 'dropdown_tags.dart';

class const _TagsLayout({
  required final TextStyle textStyle,
  required final TextScaler textScaler,
  required final TextDirection textDirection,
  required final bool isRemovable,
}) {
  static const double gap = AppSpacingScale.xs;
  static const double radius = AppRadius.xs;
  static const tagPadding = EdgeInsets.symmetric(
    horizontal: AppSpacingScale.sm,
    vertical: AppSpacingScale.xxs,
  );
  static const double closeGap = AppSpacingScale.xs;
  static const double closePadding = AppSpacingScale.xxs;
  static const double closeIconSize = AppIconSize.sm;

  static String counterLabel(int count) => '+$count';

  int visibleCount<T>(
    List<AppDropdownItem<T>> items, {
    required double maxWidth,
  }) {
    var usedWidth = 0.0;

    for (var index = 0; index < items.length; index++) {
      final tagWidth =
          usedWidth + (index > 0 ? gap : 0) + _tagWidth(items[index]);
      final hiddenCount = items.length - index - 1;
      final counterWidth = hiddenCount > 0
          ? gap + _counterWidth(hiddenCount)
          : 0;

      if (tagWidth + counterWidth > maxWidth) {
        return index;
      }
      usedWidth = tagWidth;
    }

    return items.length;
  }

  double _tagWidth<T>(AppDropdownItem<T> item) {
    final closeWidth = isRemovable && item.isEnabled
        ? closeGap + closeIconSize + closePadding * 2
        : 0;

    return tagPadding.horizontal + _textWidth(item.fieldLabel) + closeWidth;
  }

  double _counterWidth(int count) {
    return tagPadding.horizontal + _textWidth(counterLabel(count));
  }

  double _textWidth(String text) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: textStyle),
      textScaler: textScaler,
      textDirection: textDirection,
      maxLines: 1,
    )..layout();
    final width = painter.width.ceilToDouble();
    painter.dispose();

    return width;
  }
}
