import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/ui_kit.dart';

class const ShowcasePage({
  super.key,
  required final List<Widget> children,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: AppInsets.page,
      child: Column(
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.section,
        children: children,
      ),
    );
  }
}

class const ShowcaseSection({
  super.key,
  required final String title,
  final String? description,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.group,
      children: [
        Column(
          crossAxisAlignment: .stretch,
          spacing: AppSpacing.hairline,
          children: [
            Text(
              title,
              style: typography.titleSm.withColor(colors.textPrimary),
            ),
            if (description case final description?)
              Text(
                description,
                style: typography.bodySm.withColor(colors.textSecondary),
              ),
          ],
        ),
        child,
      ],
    );
  }
}

class const ShowcaseCenter({
  super.key,
  final double maxWidth = 400,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: AppInsets.page,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: child,
        ),
      ),
    );
  }
}

class const ShowcaseCaption({
  super.key,
  required final String text,
  final String? detail,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (colors, typography) = (theme.colorsTheme, theme.typographyTheme);

    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          text,
          style: typography.captionLg.w600.withColor(colors.textPrimary),
        ),
        if (detail case final detail?)
          Text(
            detail,
            style: typography.captionSm.withColor(colors.textSecondary),
          ),
      ],
    );
  }
}

class const ShowcaseWrap({
  super.key,
  required final List<Widget> children,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.section,
      runSpacing: AppSpacing.section,
      crossAxisAlignment: .end,
      children: children,
    );
  }
}

/// One labelled state of a widget. [width] bounds a child that fills the
/// width it gets (fields, controls with a title); without it, the child
/// keeps its own size.
class const ShowcaseTile({
  super.key,
  required final String label,
  final double? width,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final tile = Column(
      mainAxisSize: .min,
      crossAxisAlignment: .start,
      spacing: AppSpacing.inlineTight,
      children: [
        ShowcaseCaption(text: label),
        child,
      ],
    );

    return width == null ? tile : SizedBox(width: width, child: tile);
  }
}
