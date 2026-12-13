import 'validation_failure.dart';

final _email = RegExp(
  r"^[a-z0-9!#$%&'*+/=?^_`{|}~-]+(\.[a-z0-9!#$%&'*+/=?^_`{|}~-]+)*"
  r'@([a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?\.)+([a-z]{2,63}|xn--[a-z0-9-]{2,59})$',
);
final _gmail = RegExp(r'^[a-z0-9]+(\.[a-z0-9]+)*(\+[^\s@]+)?@gmail\.com$');

ValidationFailure? checkEmail(String input) {
  final email = input.trim().toLowerCase();

  if (email.isEmpty) return ValidationFailure.empty;
  if (email.length > 254 || email.indexOf('@') > 64) {
    return ValidationFailure.invalidFormat;
  }
  return _email.hasMatch(email) ? null : ValidationFailure.invalidFormat;
}

ValidationFailure? checkGmail(String input) {
  final email = input.trim().toLowerCase();

  if (email.isEmpty) return ValidationFailure.empty;
  return _gmail.hasMatch(email) ? null : ValidationFailure.invalidFormat;
}

bool isValidEmail(String input) => checkEmail(input) == null;

bool isValidGmail(String input) => checkGmail(input) == null;
