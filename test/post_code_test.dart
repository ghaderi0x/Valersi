import 'package:test/test.dart';
import 'package:valersi/valersi.dart';

void main() {
  group('Valersi.postCode', () {
    test('accepts valid codes', () {
      expect(Valersi.postCode('7133134567'), isTrue);
      expect(Valersi.postCode('9133178901'), isTrue);
      expect(Valersi.postCode('1969957413'), isTrue);
      expect(Valersi.postCode('6494100000'), isTrue);
    });

    test('ignores spaces and dashes', () {
      expect(Valersi.postCode('44131-44371'), isTrue);
      expect(Valersi.postCode('16111 34567'), isTrue);
      expect(Valersi.postCode('16111-34567'), isTrue);
      expect(Valersi.postCode('649 41 000 00'), isTrue);
      expect(Valersi.postCode(' 7133134567 '), isTrue);
    });

    test('rejects wrong lengths and non-digits', () {
      expect(Valersi.postCode('123456789'), isFalse);
      expect(Valersi.postCode('713313456'), isFalse);
      expect(Valersi.postCode('71331345677'), isFalse);
      expect(Valersi.postCode('71331a4567'), isFalse);
      expect(Valersi.postCode(''), isFalse);
    });

    test('rejects codes that break the Iran Post rules', () {
      expect(Valersi.postCode('0000000000'), isFalse);
      expect(Valersi.postCode('1234567890'), isFalse);
      expect(Valersi.postCode('1111111111'), isFalse);
      expect(Valersi.postCode('9999999999'), isFalse);
      expect(Valersi.postCode('0133156789'), isFalse);
      expect(Valersi.postCode('2133156789'), isFalse);
      expect(Valersi.postCode('7133534567'), isFalse);
      expect(Valersi.postCode('7133034567'), isFalse);
      expect(Valersi.postCode('7133124567'), isFalse);
    });
  });
}
