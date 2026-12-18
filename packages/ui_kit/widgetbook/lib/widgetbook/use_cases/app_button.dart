import 'package:material_ui/material_ui.dart';
import 'package:ui_kit_widgetbook/widgetbook/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:ui_kit/ui_kit.dart';

@widgetbook.UseCase(name: 'Playground', type: AppButton)
Widget buildAppButtonPlayground(BuildContext context) {
  final isIconOnly = context.knobs.boolean(label: 'Icon only');
  final label = context.knobs.string(label: 'Label', initialValue: 'Continue');
  final variant = context.enumKnob(
    label: 'Variant',
    values: AppButtonVariant.values,
  );
  final surface = context.enumKnob(
    label: 'Surface',
    values: AppButtonSurface.values,
  );
  final size = context.enumKnob(
    label: 'Size',
    values: AppButtonSize.values,
    initial: AppButtonSize.md,
  );
  final leading = context.iconKnob(
    label: 'Leading icon (icon only: settings if none)',
  );
  final trailing = context.iconKnob(label: 'Trailing icon');
  final isLoading = context.knobs.boolean(label: 'Loading');
  final isEnabled = context.knobs.boolean(
    label: 'Enabled',
    initialValue: true,
  );
  final isFullWidth = context.knobs.boolean(label: 'Full width');
  final onPressed = isEnabled ? () {} : null;

  final button = isIconOnly
      ? AppButton.icon(
          icon: Icon(leading ?? AppIcons.settings),
          semanticLabel: label,
          variant: variant,
          surface: surface,
          size: size,
          isLoading: isLoading,
          onPressed: onPressed,
        )
      : AppButton(
          label: label,
          variant: variant,
          surface: surface,
          size: size,
          leading: leading != null ? Icon(leading) : null,
          trailing: trailing != null ? Icon(trailing) : null,
          isLoading: isLoading,
          onPressed: onPressed,
        );

  return _Backdrop(
    surface: surface,
    child: isFullWidth
        ? ShowcaseCenter(
            child: Column(crossAxisAlignment: .stretch, children: [button]),
          )
        : Center(child: button),
  );
}

@widgetbook.UseCase(name: 'States', type: AppButton)
Widget buildAppButtonStates(BuildContext context) {
  final size = context.enumKnob(
    label: 'Size',
    values: AppButtonSize.values,
    initial: AppButtonSize.md,
  );
  final surface = context.enumKnob(
    label: 'Surface',
    values: AppButtonSurface.values,
  );
  final label = context.knobs.string(label: 'Label', initialValue: 'Continue');
  final icon = context.iconKnob(label: 'Icon', initial: 'add') ?? AppIcons.add;

  final states = <(String, Widget Function(AppButtonVariant))>[
    (
      'Default',
      (variant) => AppButton(
        label: label,
        variant: variant,
        surface: surface,
        size: size,
        onPressed: () {},
      ),
    ),
    (
      'Leading icon',
      (variant) => AppButton(
        label: label,
        leading: Icon(icon),
        variant: variant,
        surface: surface,
        size: size,
        onPressed: () {},
      ),
    ),
    (
      'Trailing icon',
      (variant) => AppButton(
        label: label,
        trailing: Icon(icon),
        variant: variant,
        surface: surface,
        size: size,
        onPressed: () {},
      ),
    ),
    (
      'Loading',
      (variant) => AppButton(
        label: label,
        variant: variant,
        surface: surface,
        size: size,
        isLoading: true,
        onPressed: () {},
      ),
    ),
    (
      'Disabled',
      (variant) => AppButton(
        label: label,
        variant: variant,
        surface: surface,
        size: size,
        onPressed: null,
      ),
    ),
    (
      'Icon only',
      (variant) => AppButton.icon(
        icon: Icon(icon),
        semanticLabel: label,
        variant: variant,
        surface: surface,
        size: size,
        onPressed: () {},
      ),
    ),
    (
      'Icon only · loading',
      (variant) => AppButton.icon(
        icon: Icon(icon),
        semanticLabel: label,
        variant: variant,
        surface: surface,
        size: size,
        isLoading: true,
        onPressed: () {},
      ),
    ),
    (
      'Icon only · disabled',
      (variant) => AppButton.icon(
        icon: Icon(icon),
        semanticLabel: label,
        variant: variant,
        surface: surface,
        size: size,
        onPressed: null,
      ),
    ),
  ];

  return _Backdrop(
    surface: surface,
    child: ShowcasePage(
      children: [
        for (final variant in AppButtonVariant.values)
          ShowcaseSection(
            title: variant.name,
            child: ShowcaseWrap(
              children: [
                for (final (name, build) in states)
                  ShowcaseTile(label: name, child: build(variant)),
              ],
            ),
          ),
      ],
    ),
  );
}

class const _Backdrop({
  required final AppButtonSurface surface,
  required final Widget child,
}) extends StatelessWidget {
  static const double _iconSize = 64;

  @override
  Widget build(BuildContext context) {
    if (surface == .plain) {
      return child;
    }

    final colors = context.theme.colorsTheme;

    return Stack(
      fit: .expand,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: .topLeft,
              end: .bottomRight,
              colors: [colors.primarySubtle, colors.primary, colors.success],
            ),
          ),
        ),
        for (var i = 0; i < 12; i++)
          Positioned(
            left: 40.0 + (i % 4) * 140,
            top: 30.0 + (i ~/ 4) * 120,
            child: Icon(
              AppIcons.all.values.elementAt(i),
              size: _iconSize,
              color: colors.onPrimary.withValues(alpha: 0.7),
            ),
          ),
        child,
      ],
    );
  }
}
