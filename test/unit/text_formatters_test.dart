import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mafia_master/app/text_formatters.dart';

TextEditingValue _run(List<TextInputFormatter> formatters, String typed) {
  var value = TextEditingValue(
    text: typed,
    selection: TextSelection.collapsed(offset: typed.length),
  );
  for (final f in formatters) {
    value = f.formatEditUpdate(TextEditingValue.empty, value);
  }
  return value;
}

void main() {
  group('digitsOnly', () {
    test('keeps Western digits as typed', () {
      expect(_run(digitsOnly, '123456').text, '123456');
    });

    test('reads Arabic-Indic digits from an Arabic keyboard', () {
      expect(_run(digitsOnly, '١٢٣٤٥٦').text, '123456');
    });

    test('reads Persian digits too', () {
      expect(_run(digitsOnly, '۰۹۸').text, '098');
    });

    test('still drops everything that is not a digit', () {
      expect(_run(digitsOnly, '1-٢ 3a').text, '123');
    });

    test('a mixed paste keeps the caret at the end', () {
      final v = _run(digitsOnly, '12٣٤');
      expect(v.text, '1234');
      expect(v.selection, const TextSelection.collapsed(offset: 4));
    });
  });

  group('RoomCodeFormatter', () {
    const f = RoomCodeFormatter();

    test('upper-cases and trims to six', () {
      expect(_run([f], 'abc-def-gh').text, 'ABCDEF');
    });

    test('reads Arabic-Indic digits in a code', () {
      expect(_run([f], 'ab٢٣cd').text, 'AB23CD');
    });

    test('drops Arabic letters rather than keeping them', () {
      expect(_run([f], 'مافيا AB23').text, 'AB23');
    });
  });
}
