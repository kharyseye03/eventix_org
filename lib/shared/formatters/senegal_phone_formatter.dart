import 'package:flutter/services.dart';

// shortcut: numéros mobiles sénégalais uniquement (9 chiffres, commence par 7),
// à généraliser si l'app ouvre d'autres pays
const int senegalPhoneLength = 9;

/// « 771234567 » → « 77 123 45 67 ».
String formatSenegalPhone(String digits) {
  const groups = [2, 3, 2, 2];
  final parts = <String>[];
  var start = 0;
  for (final size in groups) {
    if (start >= digits.length) break;
    final end = (start + size).clamp(0, digits.length);
    parts.add(digits.substring(start, end));
    start = end;
  }
  return parts.join(' ');
}

/// « 771234500 » → « 77 ••• •• 00 » : on ne montre que le début et la fin.
String maskSenegalPhone(String digits) {
  if (digits.length != senegalPhoneLength) return formatSenegalPhone(digits);
  return '${digits.substring(0, 2)} ••• •• ${digits.substring(7)}';
}

bool isValidSenegalMobile(String digits) =>
    digits.length == senegalPhoneLength && digits.startsWith('7');

/// Ne garde que les chiffres (9 max) et les espace pendant la saisie.
class SenegalPhoneFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    if (digits.length > senegalPhoneLength) {
      digits = digits.substring(0, senegalPhoneLength);
    }
    final text = formatSenegalPhone(digits);
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
