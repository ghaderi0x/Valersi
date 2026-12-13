import 'package:test/test.dart';
import 'package:valersi/valersi.dart';

void main() {
  group('Valersi.nationalCode', () {
    test('accepts valid codes', () {
      expect(Valersi.nationalCode('1653976772'), isTrue);
      expect(Valersi.nationalCode('8720001118'), isTrue);
      expect(Valersi.nationalCode('9417507941'), isTrue);
      expect(Valersi.nationalCode('7182672626'), isTrue);
      expect(Valersi.nationalCode('2000010008'), isTrue);
    });

    test('rejects wrong lengths', () {
      expect(Valersi.nationalCode('123'), isFalse);
      expect(Valersi.nationalCode('001234567'), isFalse);
      expect(Valersi.nationalCode('20000100088'), isFalse);
      expect(Valersi.nationalCode(''), isFalse);
    });

    test('rejects non-ASCII-digit input', () {
      expect(Valersi.nationalCode('00123a5678'), isFalse);
      expect(Valersi.nationalCode('۱۲۳۴۵۶۷۸۹۰'), isFalse);
      expect(Valersi.nationalCode('0012-345678'), isFalse);
      expect(Valersi.nationalCode('abc'), isFalse);
      expect(Valersi.nationalCode('001234567 '), isFalse);
    });

    test('rejects a wrong check digit', () {
      expect(Valersi.nationalCode('1653976773'), isFalse);
      expect(Valersi.nationalCode('9788127012'), isFalse);
      expect(Valersi.nationalCode('0412157315'), isFalse);
    });

    test('rejects a single digit repeated ten times', () {
      for (var d = 0; d <= 9; d++) {
        expect(Valersi.nationalCode('$d' * 10), isFalse);
      }
    });
  });
}
