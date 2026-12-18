import 'package:flutter/services.dart';

import 'package:ui_kit/src/services/decimal_separator_text_input_formatter.dart';
import 'package:ui_kit/src/services/phone_number_text_input_formatter.dart';

enum TextInputMask() {
  phone,
  number,
  numberSigned,
  decimal,
  decimal2,
  decimal2Signed,
  noSpace;

  List<TextInputFormatter> get formatters {
    return switch (this) {
      phone => [
        const PhoneNumberTextInputFormatter(),
      ],
      number => [
        FilteringTextInputFormatter.digitsOnly,
      ],
      numberSigned => [
        _PatternTextInputFormatter(RegExp(r'^-?\d*$')),
      ],
      decimal => [
        const DecimalSeparatorTextInputFormatter(),
        _PatternTextInputFormatter(RegExp(r'^\d*\.?\d*$')),
      ],
      decimal2 => [
        const DecimalSeparatorTextInputFormatter(),
        _PatternTextInputFormatter(RegExp(r'^\d*\.?\d{0,2}$')),
      ],
      decimal2Signed => [
        const DecimalSeparatorTextInputFormatter(),
        _PatternTextInputFormatter(RegExp(r'^-?\d*\.?\d{0,2}$')),
      ],
      noSpace => [
        FilteringTextInputFormatter.deny(RegExp(r'\s')),
      ],
    };
  }

  TextInputType? get keyboardType {
    return switch (this) {
      phone => .phone,
      number => .number,
      numberSigned => const .numberWithOptions(signed: true),
      decimal || decimal2 => const .numberWithOptions(decimal: true),
      decimal2Signed => const .numberWithOptions(decimal: true, signed: true),
      noSpace => null,
    };
  }
}

// Rejects an edit whose whole text does not match [_pattern] and keeps the
// previous value, instead of cutting the text at the first mismatch the way
// `FilteringTextInputFormatter.allow` does. A previous value that does not
// match either (e.g. set from code) does not block edits.
class _PatternTextInputFormatter(final RegExp _pattern)
    extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (_pattern.hasMatch(newValue.text) || !_pattern.hasMatch(oldValue.text)) {
      return newValue;
    }

    return oldValue;
  }
}
