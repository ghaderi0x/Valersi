import 'validation_failure.dart';

final _onlyDigits = RegExp(r'^[0-9]+$');

ValidationFailure? checkDigitString(String value, int length) {
  if (value.isEmpty) return ValidationFailure.empty;
  if (!_onlyDigits.hasMatch(value)) return ValidationFailure.invalidCharacters;
  if (value.length < length) return ValidationFailure.tooShort;
  if (value.length > length) return ValidationFailure.tooLong;
  return null;
}
