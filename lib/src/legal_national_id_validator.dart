import 'digit_check.dart';
import 'to_english_numbers_validator.dart';
import 'validation_failure.dart';

const _weights = [29, 27, 23, 19, 17, 29, 27, 23, 19, 17];

ValidationFailure? checkLegalId(String input) {
  final id = toEnglishDigits(input);

  final failure = checkDigitString(id, 11);
  if (failure != null) return failure;

  final digits = [for (var i = 0; i < 11; i++) int.parse(id[i])];
  final offset = digits[9] + 2;

  var sum = 0;
  for (var i = 0; i < 10; i++) {
    sum += (digits[i] + offset) * _weights[i];
  }

  final remainder = sum % 11;
  final expected = remainder == 10 ? 0 : remainder;

  return expected == digits[10] ? null : ValidationFailure.invalidChecksum;
}

bool isValidLegalId(String input) => checkLegalId(input) == null;
