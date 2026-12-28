import 'package:flutter/services.dart';

import '../ui/western_digits.dart';

/// Input formatters for UI fields. They live here, outside `lib/ui`, because
/// L-10 keeps `services.dart` (and with it `HapticFeedback`) out of the UI.
///
/// Both read Arabic-Indic digits (٠-٩, and the Persian ۰-۹) as 0-9 before they
/// filter. An Arabic keyboard types those, and without the mapping a player
/// typing the code from their email got an empty field and no hint why.
final List<TextInputFormatter> digitsOnly = [
  const WesternDigitsFormatter(),
  FilteringTextInputFormatter.digitsOnly,
];

/// Rewrites Arabic-Indic and Persian digits as Western ones, one for one, so
/// the text keeps its length and the caret stays where it was.
class WesternDigitsFormatter extends TextInputFormatter {
  const WesternDigitsFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = westernDigits(newValue.text);
    if (text == newValue.text) return newValue;
    return newValue.copyWith(text: text);
  }
}

/// A room code as typed or pasted: letters and digits only, upper case, six.
class RoomCodeFormatter extends TextInputFormatter {
  const RoomCodeFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final clean = westernDigits(newValue.text)
        .replaceAll(RegExp(r'[^A-Za-z0-9]'), '')
        .toUpperCase();
    final code = clean.length > 6 ? clean.substring(0, 6) : clean;
    if (code == newValue.text) return newValue;
    return TextEditingValue(
      text: code,
      selection: TextSelection.collapsed(offset: code.length),
    );
  }
}
