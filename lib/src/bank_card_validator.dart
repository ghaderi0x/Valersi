import 'digit_check.dart';
import 'to_english_numbers_validator.dart';
import 'validation_failure.dart';

ValidationFailure? checkBankCard(String input) {
  final card = toEnglishDigits(input).replaceAll(RegExp(r'[\s-]'), '');

  final failure = checkDigitString(card, 16);
  if (failure != null) return failure;
  if (card == '0' * 16) return ValidationFailure.repeatedDigits;

  var sum = 0;
  for (var i = 0; i < card.length; i++) {
    var digit = int.parse(card[card.length - 1 - i]);
    if (i.isOdd) {
      digit *= 2;
      if (digit > 9) digit -= 9;
    }
    sum += digit;
  }

  return sum % 10 == 0 ? null : ValidationFailure.invalidChecksum;
}

bool isValidBankCard(String input) => checkBankCard(input) == null;
