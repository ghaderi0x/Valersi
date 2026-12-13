import 'to_english_numbers_validator.dart';
import 'validation_failure.dart';

final _mobile = RegExp(r'^(?:(?:\+|00)?98|0)?9[0-59][0-9]{8}$');

ValidationFailure? checkMobile(String input) {
  final number = toEnglishDigits(input).replaceAll(RegExp(r'[\s\-()]'), '');

  if (number.isEmpty) return ValidationFailure.empty;
  return _mobile.hasMatch(number) ? null : ValidationFailure.invalidFormat;
}

bool isValidMobile(String input) => checkMobile(input) == null;
