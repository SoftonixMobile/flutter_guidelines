import 'package:flutter/services.dart';

import 'package:phone_numbers_parser/phone_numbers_parser.dart';

// Input starting with '+' is formatted as `+<countryCode> <national format>`.
// Anything else stays plain digits, so no default country is assumed.
class const PhoneNumberTextInputFormatter() extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp('[^0-9]'), '');
    final isInternational = newValue.text.trimLeft().startsWith('+');
    if (digits.isEmpty) {
      // Keep a lone '+' so the user can start an international number.
      return isInternational
          ? const TextEditingValue(
              text: '+',
              selection: .collapsed(offset: 1),
            )
          : .empty;
    }

    final formatted = isInternational ? _formatInternational(digits) : digits;

    // Reposition the cursor by counting how many digits precede it.
    final cursor = newValue.selection.end.clamp(0, newValue.text.length);
    final digitsBeforeCursor = newValue.text
        .substring(0, cursor)
        .replaceAll(RegExp('[^0-9]'), '')
        .length;

    // With no digits before the caret, keep it before the first digit
    // (after a leading '+') instead of jumping to the end.
    var seenDigits = 0;
    var offset = digitsBeforeCursor == 0 ? 0 : formatted.length;
    for (var i = 0; i < formatted.length; i++) {
      if (_isDigit(formatted[i])) {
        if (digitsBeforeCursor == 0) {
          offset = i;
          break;
        }
        seenDigits++;
        if (seenDigits == digitsBeforeCursor) {
          offset = i + 1;
          break;
        }
      }
    }

    return TextEditingValue(
      text: formatted,
      selection: .collapsed(offset: offset),
    );
  }

  // Falls back to `+<digits>` while the number is too short to resolve a
  // country.
  String _formatInternational(String digits) {
    try {
      final phone = PhoneNumber.parse('+$digits');
      return phone.nsn.isEmpty ? '+${phone.countryCode}' : phone.format();
    } on PhoneNumberException {
      return '+$digits';
    }
  }

  bool _isDigit(String char) =>
      char.codeUnitAt(0) >= 0x30 && char.codeUnitAt(0) <= 0x39;
}
