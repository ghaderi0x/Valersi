import 'package:test/test.dart';
import 'package:valersi/valersi.dart';

void main() {
  group('Valersi.jalaliDate', () {
    test('accepts real dates in the supported shapes', () {
      expect(Valersi.jalaliDate('1403/05/12'), isTrue);
      expect(Valersi.jalaliDate('1403-5-12'), isTrue);
      expect(Valersi.jalaliDate('1403.05.12'), isTrue);
      expect(Valersi.jalaliDate('14030512'), isTrue);
      expect(Valersi.jalaliDate(' 1403/05/12 '), isTrue);
      expect(Valersi.jalaliDate('۱۴۰۳/۰۵/۱۲'), isTrue);
      expect(Valersi.jalaliDate('١٤٠٣/٠٥/١٢'), isTrue);
    });

    test('knows month lengths', () {
      expect(Valersi.jalaliDate('1403/01/31'), isTrue);
      expect(Valersi.jalaliDate('1403/06/31'), isTrue);
      expect(Valersi.jalaliDate('1403/07/30'), isTrue);
      expect(Valersi.jalaliDate('1403/11/30'), isTrue);
      expect(Valersi.jalaliDate('1403/07/31'), isFalse);
      expect(Valersi.jalaliDate('1403/11/31'), isFalse);
      expect(Valersi.jalaliDate('1403/05/32'), isFalse);
      expect(Valersi.jalaliDate('1403/05/00'), isFalse);
    });

    test('knows leap years', () {
      for (final year in [1395, 1399, 1403, 1408, 1412]) {
        expect(Valersi.jalaliDate('$year/12/30'), isTrue);
      }
      for (final year in [1400, 1401, 1402, 1404, 1405]) {
        expect(Valersi.jalaliDate('$year/12/30'), isFalse);
        expect(Valersi.jalaliDate('$year/12/29'), isTrue);
      }
    });

    test('rejects bad shapes and ranges', () {
      expect(Valersi.jalaliDate(''), isFalse);
      expect(Valersi.jalaliDate('abc'), isFalse);
      expect(Valersi.jalaliDate('1403/13/01'), isFalse);
      expect(Valersi.jalaliDate('1403/00/10'), isFalse);
      expect(Valersi.jalaliDate('0000/01/01'), isFalse);
      expect(Valersi.jalaliDate('403/05/12'), isFalse);
      expect(Valersi.jalaliDate('1403/05-12'), isFalse);
      expect(Valersi.jalaliDate('1403/05'), isFalse);
      expect(Valersi.jalaliDate('1403/05/12/1'), isFalse);
      expect(Valersi.jalaliDate('1403/5/123'), isFalse);
      expect(Valersi.jalaliDate('140305121'), isFalse);
    });

    test('reports the right reason', () {
      expect(Valersi.checkJalaliDate('1403/05/12'), isNull);
      expect(Valersi.checkJalaliDate(''), ValidationFailure.empty);
      expect(Valersi.checkJalaliDate('abc'), ValidationFailure.invalidFormat);
      expect(
        Valersi.checkJalaliDate('1403/13/01'),
        ValidationFailure.invalidMonth,
      );
      expect(
        Valersi.checkJalaliDate('1403/00/01'),
        ValidationFailure.invalidMonth,
      );
      expect(
        Valersi.checkJalaliDate('1403/07/31'),
        ValidationFailure.invalidDay,
      );
      expect(
        Valersi.checkJalaliDate('1404/12/30'),
        ValidationFailure.invalidDay,
      );
    });
  });
}
