import 'digit_check.dart';
import 'to_english_numbers_validator.dart';
import 'validation_failure.dart';

final _sameDigit = RegExp(r'^([0-9])\1{9}$');

ValidationFailure? checkNationalCode(String input) {
  final code = toEnglishDigits(input);

  final failure = checkDigitString(code, 10);
  if (failure != null) return failure;
  if (_sameDigit.hasMatch(code)) return ValidationFailure.repeatedDigits;

  var sum = 0;
  for (var i = 0; i < 9; i++) {
    sum += int.parse(code[i]) * (10 - i);
  }

  final remainder = sum % 11;
  final checkDigit = int.parse(code[9]);
  final expected = remainder < 2 ? remainder : 11 - remainder;

  return checkDigit == expected ? null : ValidationFailure.invalidChecksum;
}

bool isValidNationalCode(String input) => checkNationalCode(input) == null;
