import 'digit_check.dart';
import 'to_english_numbers_validator.dart';
import 'validation_failure.dart';

final _postCode = RegExp(r'^[13-9]{4}[1346-9][013-9]{5}$');
final _sameStart = RegExp(r'^([0-9])\1{3}');

ValidationFailure? checkPostCode(String input) {
  final code = toEnglishDigits(input).trim().replaceAll(RegExp(r'[\s-]'), '');

  final failure = checkDigitString(code, 10);
  if (failure != null) return failure;
  if (_sameStart.hasMatch(code)) return ValidationFailure.repeatedDigits;

  return _postCode.hasMatch(code) ? null : ValidationFailure.invalidFormat;
}

bool isValidPostCode(String input) => checkPostCode(input) == null;
