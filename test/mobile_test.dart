import 'package:test/test.dart';
import 'package:valersi/valersi.dart';

void main() {
  group('Valersi.mobile', () {
    test('accepts the local format', () {
      expect(Valersi.mobile('09123456789'), isTrue);
      expect(Valersi.mobile('09351234567'), isTrue);
      expect(Valersi.mobile('09001234567'), isTrue);
      expect(Valersi.mobile('09211234567'), isTrue);
      expect(Valersi.mobile('09411234567'), isTrue);
      expect(Valersi.mobile('09981234567'), isTrue);
      expect(Valersi.mobile('09991234567'), isTrue);
    });

    test('accepts international forms', () {
      expect(Valersi.mobile('9123456789'), isTrue);
      expect(Valersi.mobile('989123456789'), isTrue);
      expect(Valersi.mobile('+989123456789'), isTrue);
      expect(Valersi.mobile('00989123456789'), isTrue);
    });

    test('ignores spaces, dashes and parentheses', () {
      expect(Valersi.mobile('0912 345 6789'), isTrue);
      expect(Valersi.mobile('0912-345-6789'), isTrue);
      expect(Valersi.mobile('+98 (912) 345 6789'), isTrue);
    });

    test('ignores surrounding whitespace', () {
      expect(Valersi.mobile(' 09123456789 '), isTrue);
      expect(Valersi.mobile('09123456789\n'), isTrue);
    });

    test('accepts Persian and Arabic-Indic digits', () {
      expect(Valersi.mobile('۰۹۱۲۳۴۵۶۷۸۹'), isTrue);
      expect(Valersi.mobile('+۹۸۹۱۲۳۴۵۶۷۸۹'), isTrue);
      expect(Valersi.mobile('٠٩١٢٣٤٥٦٧٨٩'), isTrue);
    });

    test('rejects prefixes no operator uses', () {
      expect(Valersi.mobile('09601234567'), isFalse);
      expect(Valersi.mobile('09701234567'), isFalse);
      expect(Valersi.mobile('09801234567'), isFalse);
      expect(Valersi.mobile('08123456789'), isFalse);
    });

    test('rejects wrong lengths and stray characters', () {
      expect(Valersi.mobile(''), isFalse);
      expect(Valersi.mobile('0912345678'), isFalse);
      expect(Valersi.mobile('091234567890'), isFalse);
      expect(Valersi.mobile('+9809123456789'), isFalse);
      expect(Valersi.mobile('0912345678a'), isFalse);
      expect(Valersi.mobile('+98912345678'), isFalse);
    });
  });
}
