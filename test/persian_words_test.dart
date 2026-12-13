import 'package:test/test.dart';
import 'package:valersi/valersi.dart';

void main() {
  group('Valersi.numberToWords', () {
    test('writes small numbers', () {
      expect(Valersi.numberToWords('0'), 'صفر');
      expect(Valersi.numberToWords('5'), 'پنج');
      expect(Valersi.numberToWords('10'), 'ده');
      expect(Valersi.numberToWords('19'), 'نوزده');
      expect(Valersi.numberToWords('20'), 'بیست');
      expect(Valersi.numberToWords('21'), 'بیست و یک');
      expect(Valersi.numberToWords('99'), 'نود و نه');
      expect(Valersi.numberToWords('100'), 'صد');
      expect(Valersi.numberToWords('101'), 'صد و یک');
      expect(Valersi.numberToWords('999'), 'نهصد و نود و نه');
    });

    test('writes thousands, millions and beyond', () {
      expect(Valersi.numberToWords('1000'), 'هزار');
      expect(Valersi.numberToWords('1234'), 'هزار و دویست و سی و چهار');
      expect(Valersi.numberToWords('2000'), 'دو هزار');
      expect(Valersi.numberToWords('1000000'), 'یک میلیون');
      expect(Valersi.numberToWords('1001000'), 'یک میلیون و یک هزار');
      expect(Valersi.numberToWords('2300000'), 'دو میلیون و سیصد هزار');
      expect(Valersi.numberToWords('1000000000'), 'یک میلیارد');
      expect(Valersi.numberToWords('1000000000000'), 'یک تریلیون');
      expect(
        Valersi.numberToWords('1234567'),
        'یک میلیون و دویست و سی و چهار هزار و پانصد و شصت و هفت',
      );
      expect(
        Valersi.numberToWords('999999999999999'),
        'نهصد و نود و نه تریلیون و نهصد و نود و نه میلیارد و '
        'نهصد و نود و نه میلیون و نهصد و نود و نه هزار و نهصد و نود و نه',
      );
    });

    test('handles signs, separators and digit styles', () {
      expect(Valersi.numberToWords('-42'), 'منفی چهل و دو');
      expect(Valersi.numberToWords('-0'), 'صفر');
      expect(Valersi.numberToWords('1,234'), 'هزار و دویست و سی و چهار');
      expect(Valersi.numberToWords('۱۲۳۴'), 'هزار و دویست و سی و چهار');
      expect(Valersi.numberToWords('٤٥٦'), 'چهارصد و پنجاه و شش');
      expect(Valersi.numberToWords('0007'), 'هفت');
      expect(Valersi.numberToWords(' 15 '), 'پانزده');
    });

    test('writes decimals', () {
      expect(Valersi.numberToWords('12.5'), 'دوازده و پنج دهم');
      expect(Valersi.numberToWords('0.5'), 'صفر و پنج دهم');
      expect(Valersi.numberToWords('0.05'), 'صفر و پنج صدم');
      expect(Valersi.numberToWords('2.75'), 'دو و هفتاد و پنج صدم');
      expect(Valersi.numberToWords('1.0'), 'یک');
      expect(Valersi.numberToWords('۱٫۵'), 'یک و پنج دهم');
    });

    test('returns null for anything else', () {
      expect(Valersi.numberToWords(''), isNull);
      expect(Valersi.numberToWords('abc'), isNull);
      expect(Valersi.numberToWords('12a'), isNull);
      expect(Valersi.numberToWords('1.2.3'), isNull);
      expect(Valersi.numberToWords('--5'), isNull);
      expect(Valersi.numberToWords('1000000000000000'), isNull);
      expect(Valersi.numberToWords('0.1234567891'), isNull);
    });
  });

  group('Valersi.wordsToNumber', () {
    test('reads numbers', () {
      expect(Valersi.wordsToNumber('صفر'), 0);
      expect(Valersi.wordsToNumber('پنج'), 5);
      expect(Valersi.wordsToNumber('سی و یک'), 31);
      expect(Valersi.wordsToNumber('صد و یازده'), 111);
      expect(Valersi.wordsToNumber('هزار'), 1000);
      expect(Valersi.wordsToNumber('هزار و دویست و سی و چهار'), 1234);
      expect(Valersi.wordsToNumber('دو میلیون و سیصد هزار'), 2300000);
      expect(Valersi.wordsToNumber('یک میلیارد'), 1000000000);
      expect(Valersi.wordsToNumber('منفی بیست و پنج'), -25);
    });

    test('reads the way people really say big amounts', () {
      expect(Valersi.wordsToNumber('هزار میلیارد'), 1000000000000);
      expect(
        Valersi.wordsToNumber('دو هزار میلیارد و پانصد میلیون'),
        2000500000000,
      );
      expect(Valersi.wordsToNumber('یک میلیون و هزار'), 1001000);
    });

    test('accepts Arabic letters and extra spacing', () {
      expect(Valersi.wordsToNumber('يك ميليون'), 1000000);
      expect(Valersi.wordsToNumber('  بیست   و  پنج '), 25);
      expect(Valersi.wordsToNumber('بیست\u200Cو\u200Cپنج'), 25);
    });

    test('returns null when it is not a number in words', () {
      expect(Valersi.wordsToNumber(''), isNull);
      expect(Valersi.wordsToNumber('و'), isNull);
      expect(Valersi.wordsToNumber('سلام'), isNull);
      expect(Valersi.wordsToNumber('منفی'), isNull);
      expect(Valersi.wordsToNumber('بیست و ده'), isNull);
      expect(Valersi.wordsToNumber('پنج بیست'), isNull);
      expect(Valersi.wordsToNumber('صد و صد'), isNull);
      expect(Valersi.wordsToNumber('هزار هزار'), isNull);
      expect(Valersi.wordsToNumber('پنج و صفر'), isNull);
      expect(Valersi.wordsToNumber('بیست و 5'), isNull);
      expect(Valersi.wordsToNumber('هزار میلیارد تریلیون'), isNull);
    });
  });

  group('words round trip', () {
    test('every number from 0 to 5000', () {
      for (var i = 0; i <= 5000; i++) {
        expect(Valersi.wordsToNumber(Valersi.numberToWords('$i')!), i);
      }
    });

    test('numbers across every magnitude', () {
      for (var i = 1; i < 2000; i++) {
        final value = (i * 7919 * 104729 + i * i * 31) % 1000000000000000;
        expect(Valersi.wordsToNumber(Valersi.numberToWords('$value')!), value);
      }
    });
  });
}
