import 'to_english_numbers_validator.dart';
import 'validation_failure.dart';

final _separated = RegExp(r'^([0-9]{4})([/.-])([0-9]{1,2})\2([0-9]{1,2})$');
final _compact = RegExp(r'^([0-9]{4})([0-9]{2})([0-9]{2})$');

const _leapRemainders = {1, 5, 9, 13, 17, 22, 26, 30};

bool _isLeapYear(int year) => _leapRemainders.contains(year % 33);

ValidationFailure? checkJalaliDate(String input) {
  final text = toEnglishDigits(input).trim();
  if (text.isEmpty) return ValidationFailure.empty;

  final int year;
  final int month;
  final int day;

  final separated = _separated.firstMatch(text);
  final compact = _compact.firstMatch(text);
  if (separated != null) {
    year = int.parse(separated[1]!);
    month = int.parse(separated[3]!);
    day = int.parse(separated[4]!);
  } else if (compact != null) {
    year = int.parse(compact[1]!);
    month = int.parse(compact[2]!);
    day = int.parse(compact[3]!);
  } else {
    return ValidationFailure.invalidFormat;
  }

  if (year < 1) return ValidationFailure.invalidFormat;
  if (month < 1 || month > 12) return ValidationFailure.invalidMonth;

  final int daysInMonth;
  if (month <= 6) {
    daysInMonth = 31;
  } else if (month <= 11) {
    daysInMonth = 30;
  } else {
    daysInMonth = _isLeapYear(year) ? 30 : 29;
  }

  if (day < 1 || day > daysInMonth) return ValidationFailure.invalidDay;
  return null;
}

bool isValidJalaliDate(String input) => checkJalaliDate(input) == null;
