import 'package:flutter/services.dart';

/// Input formatters for UI fields. They live here, outside `lib/ui`, because
/// L-10 keeps `services.dart` (and with it `HapticFeedback`) out of the UI.
final List<TextInputFormatter> digitsOnly = [
  FilteringTextInputFormatter.digitsOnly,
];

/// A room code as typed or pasted: letters and digits only, upper case, six.
class RoomCodeFormatter extends TextInputFormatter {
  const RoomCodeFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final clean = newValue.text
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
