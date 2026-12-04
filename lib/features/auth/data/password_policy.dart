/// Règles que doit respecter le mot de passe à la création du compte.
abstract final class PasswordPolicy {
  static const int minLength = 12;

  static bool hasMinLength(String password) => password.length >= minLength;

  static bool hasLetterAndDigit(String password) =>
      password.contains(RegExp(r'[A-Za-zÀ-ÿ]')) &&
      password.contains(RegExp(r'\d'));

  /// Une confirmation vide ne compte pas comme identique.
  static bool matches(String password, String confirmation) =>
      confirmation.isNotEmpty && password == confirmation;

  static bool isValid(String password, String confirmation) =>
      hasMinLength(password) &&
      hasLetterAndDigit(password) &&
      matches(password, confirmation);
}
