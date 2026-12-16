import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/localization/index.dart';
import 'package:ui_kit/src/theme/index.dart';
import 'package:ui_kit/src/widgets/decorators/app_field_types.dart';
import 'package:ui_kit/src/widgets/inputs/raw_text_input.dart';

class const AppSearchInput({
  super.key,
  final TextEditingController? controller,
  final FocusNode? focusNode,
  final String? hintText,
  final AppFieldDecoration decoration = const AppFieldDecoration(),
  final bool autofocus = false,
  final ValueChanged<String>? onChanged,
  final ValueChanged<String>? onSubmitted,
}) extends StatelessWidget {
  static const defaultBorderRadius = BorderRadius.all(.circular(AppRadius.lg));

  @override
  Widget build(BuildContext context) {
    final localizations = AppUiLocalizations.of(context);

    return RawTextInput(
      controller: controller,
      focusNode: focusNode,
      decoration: decoration.copyWith(
        leading: decoration.leading ?? const Icon(AppIcons.search),
        borderRadius: decoration.borderRadius ?? defaultBorderRadius,
      ),
      hintText: hintText ?? localizations.search,
      textInputAction: .search,
      autocorrect: false,
      autofocus: autofocus,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
    );
  }
}
