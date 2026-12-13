import 'to_english_numbers_validator.dart';
import 'to_persian_numbers_validator.dart';

String _digitsOnly(String text) => text.replaceAll(RegExp(r'[^0-9]'), '');

String formatAmount(String input) {
  final text = input.trim();
  final persian = RegExp(r'[\u06F0-\u06F9]').hasMatch(text);
  final latin = toEnglishDigits(text);
  final negative = latin.startsWith('-') || latin.startsWith('\u2212');

  final parts = latin.split(RegExp(r'[.\u066B]'));
  final whole = _digitsOnly(parts.first)
      .replaceFirst(RegExp(r'^0+(?=[0-9])'), '');
  final fraction = parts.length > 1 ? _digitsOnly(parts[1]) : '';
  if (whole.isEmpty && fraction.isEmpty) return '0';

  final grouped = (whole.isEmpty ? '0' : whole).replaceAllMapped(
    RegExp(r'\B(?=([0-9]{3})+$)'),
    (_) => ',',
  );
  final number = fraction.isEmpty ? grouped : '$grouped.$fraction';
  final isZero = grouped == '0' && !fraction.contains(RegExp(r'[1-9]'));
  final signed = negative && !isZero ? '-$number' : number;

  return persian ? toPersianDigits(signed) : signed;
}
