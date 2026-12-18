import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/widgets/decorators/app_field_types.dart';
import 'package:ui_kit/src/widgets/inputs/raw_text_input.dart';

class const AppTextArea({
  super.key,
  final TextEditingController? controller,
  final FocusNode? focusNode,
  final int? maxLines,
  final String? hintText,
  final AppFieldDecoration decoration = const AppFieldDecoration(),
  final bool autofocus = false,
  final ValueChanged<String>? onChanged,
}) extends StatelessWidget {
  static const defaultHeight = 128.0;

  @override
  Widget build(BuildContext context) {
    return RawTextInput(
      controller: controller,
      focusNode: focusNode,
      decoration: decoration.height == null
          ? decoration.copyWith(height: defaultHeight)
          : decoration,
      hintText: hintText,
      keyboardType: .multiline,
      textInputAction: .newline,
      maxLines: maxLines ?? 1,
      expands: maxLines == null,
      autofocus: autofocus,
      onChanged: onChanged,
    );
  }
}
