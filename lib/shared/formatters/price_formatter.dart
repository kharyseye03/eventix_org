import 'package:flutter/services.dart';

import '../../core/constants/constants.dart';

/// 10000 → « 10 000 » : chiffres groupés par trois, à la française.
String groupThousands(int value) {
  final digits = value.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(' ');
    buffer.write(digits[i]);
  }
  return buffer.toString();
}

/// 2000 → « 2 000 F CFA ».
String formatPrice(int amount) =>
    '${groupThousands(amount)} ${AppStrings.currency}';

/// « 10 000 » → 10000 ; texte vide → 0.
int parseGroupedInt(String text) =>
    int.tryParse(text.replaceAll(RegExp(r'\D'), '')) ?? 0;

/// Ne garde que les chiffres et les groupe par milliers pendant la saisie.
class ThousandsInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    // 12 chiffres au plus : largement assez, et int.parse ne déborde pas
    if (digits.length > 12) digits = digits.substring(0, 12);
    final text = digits.isEmpty ? '' : groupThousands(int.parse(digits));
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
