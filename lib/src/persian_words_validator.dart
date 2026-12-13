import 'normalize_persian_validator.dart';
import 'to_english_numbers_validator.dart';

const _zwnj = '\u200C';
const _maxValue = 999999999999999;
const _noScale = 1000000000000000;

const _ones = [
  'صفر',
  'یک',
  'دو',
  'سه',
  'چهار',
  'پنج',
  'شش',
  'هفت',
  'هشت',
  'نه',
  'ده',
  'یازده',
  'دوازده',
  'سیزده',
  'چهارده',
  'پانزده',
  'شانزده',
  'هفده',
  'هجده',
  'نوزده',
];
const _tens = [
  '',
  '',
  'بیست',
  'سی',
  'چهل',
  'پنجاه',
  'شصت',
  'هفتاد',
  'هشتاد',
  'نود',
];
const _hundreds = [
  '',
  'صد',
  'دویست',
  'سیصد',
  'چهارصد',
  'پانصد',
  'ششصد',
  'هفتصد',
  'هشتصد',
  'نهصد',
];
const _scaleNames = ['', 'هزار', 'میلیون', 'میلیارد', 'تریلیون'];
const _fractionNames = [
  '',
  'دهم',
  'صدم',
  'هزارم',
  'ده$_zwnjهزارم',
  'صد$_zwnjهزارم',
  'میلیونیم',
  'ده$_zwnjمیلیونیم',
  'صد$_zwnjمیلیونیم',
  'میلیاردیم',
];

final _unitValues = <String, int>{
  for (var i = 1; i < 20; i++) _ones[i]: i,
  for (var i = 2; i < 10; i++) _tens[i]: i * 10,
  for (var i = 1; i < 10; i++) _hundreds[i]: i * 100,
};
const _scaleValues = <String, int>{
  'هزار': 1000,
  'میلیون': 1000000,
  'میلیارد': 1000000000,
  'تریلیون': 1000000000000,
};

final _number = RegExp(r'^([-\u2212])?([0-9]+)(?:[.\u066B]([0-9]+))?$');

String _groupWords(int value) {
  final parts = <String>[];
  if (value >= 100) parts.add(_hundreds[value ~/ 100]);

  final rest = value % 100;
  if (rest >= 20) {
    parts.add(_tens[rest ~/ 10]);
    if (rest % 10 != 0) parts.add(_ones[rest % 10]);
  } else if (rest > 0) {
    parts.add(_ones[rest]);
  }
  return parts.join(' و ');
}

String _wholeWords(String digits) {
  final trimmed = digits.replaceFirst(RegExp(r'^0+(?=[0-9])'), '');
  if (trimmed == '0') return _ones[0];

  final padded = trimmed.padLeft((trimmed.length + 2) ~/ 3 * 3, '0');
  final groupCount = padded.length ~/ 3;
  final parts = <String>[];

  for (var i = 0; i < groupCount; i++) {
    final value = int.parse(padded.substring(i * 3, i * 3 + 3));
    if (value == 0) continue;

    final scale = groupCount - 1 - i;
    if (scale == 0) {
      parts.add(_groupWords(value));
    } else if (scale == 1 && value == 1 && parts.isEmpty) {
      parts.add(_scaleNames[1]);
    } else {
      parts.add('${_groupWords(value)} ${_scaleNames[scale]}');
    }
  }
  return parts.join(' و ');
}

String? numberToWordsText(String input) {
  final text = toEnglishDigits(input).replaceAll(RegExp(r'[,\u066C\s]'), '');
  final match = _number.firstMatch(text);
  if (match == null) return null;

  final whole = match[2]!.replaceFirst(RegExp(r'^0+(?=[0-9])'), '');
  final fraction = (match[3] ?? '').replaceFirst(RegExp(r'0+$'), '');
  if (whole.length > 15 || fraction.length > 9) return null;

  final wholeWords = _wholeWords(whole);
  final String words;
  if (fraction.isEmpty) {
    words = wholeWords;
  } else {
    final fractionWords =
        '${_wholeWords(fraction)} ${_fractionNames[fraction.length]}';
    words = '$wholeWords و $fractionWords';
  }

  final isZero = whole == '0' && fraction.isEmpty;
  return match[1] != null && !isZero ? 'منفی $words' : words;
}

int? wordsToNumberValue(String input) {
  var tokens = normalizePersianText(input)
      .replaceAll(_zwnj, ' ')
      .split(RegExp(r'\s+'))
      .where((token) => token.isNotEmpty && token != 'و')
      .toList();
  if (tokens.isEmpty) return null;

  final negative = tokens.first == 'منفی';
  if (negative) tokens = tokens.sublist(1);
  if (tokens.isEmpty) return null;
  if (tokens.length == 1 && tokens.first == _ones[0]) return 0;

  var total = 0;
  var group = 0;
  var stage = 4;
  var lastScale = _noScale;
  var afterScale = false;

  for (final token in tokens) {
    final unit = _unitValues[token];
    if (unit != null) {
      final level = unit >= 100
          ? 3
          : unit >= 20
              ? 2
              : 1;
      if (level >= stage || (stage == 2 && unit >= 10)) return null;
      stage = level;
      group += unit;
      afterScale = false;
      continue;
    }

    final scale = _scaleValues[token];
    if (scale == null) return null;

    if (group == 0) {
      if (afterScale && total > 0 && scale > lastScale) {
        if (total > _maxValue ~/ scale) return null;
        total *= scale;
      } else if (scale < lastScale) {
        total += scale;
      } else {
        return null;
      }
    } else {
      if (scale >= lastScale) return null;
      total += group * scale;
    }

    if (total > _maxValue) return null;
    lastScale = scale;
    group = 0;
    stage = 4;
    afterScale = true;
  }

  total += group;
  return negative ? -total : total;
}
