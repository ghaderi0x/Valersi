import 'digit_check.dart';
import 'to_english_numbers_validator.dart';
import 'validation_failure.dart';

ValidationFailure? checkIban(String input) {
  var sheba = toEnglishDigits(input)
      .replaceAll(RegExp(r'[\s-]'), '')
      .toUpperCase();
  if (sheba.startsWith('IR')) sheba = sheba.substring(2);

  final failure = checkDigitString(sheba, 24);
  if (failure != null) return failure;

  final rearranged = '${sheba.substring(2)}1827${sheba.substring(0, 2)}';

  var remainder = 0;
  for (final unit in rearranged.codeUnits) {
    remainder = (remainder * 10 + unit - 0x30) % 97;
  }

  return remainder == 1 ? null : ValidationFailure.invalidChecksum;
}

bool isValidIban(String input) => checkIban(input) == null;
