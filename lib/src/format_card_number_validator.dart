import 'to_english_numbers_validator.dart';
import 'to_persian_numbers_validator.dart';

String formatCardNumberText(String input) {
  final persian = RegExp(r'[\u06F0-\u06F9]').hasMatch(input);
  final grouped = toEnglishDigits(input)
      .replaceAll(RegExp(r'[^0-9]'), '')
      .replaceAllMapped(RegExp(r'([0-9]{4})(?=[0-9])'), (m) => '${m[1]} ');

  return persian ? toPersianDigits(grouped) : grouped;
}
