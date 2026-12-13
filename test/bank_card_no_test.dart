import 'package:test/test.dart';
import 'package:valersi/valersi.dart';

void main() {
  group('Valersi.bankCard', () {
    test('accepts valid cards', () {
      expect(Valersi.bankCard('5029387020000656'), isTrue);
      expect(Valersi.bankCard('6037991199500590'), isTrue);
      expect(Valersi.bankCard('5022297000154406'), isTrue);
    });

    test('rejects bad checksums and all zeros', () {
      expect(Valersi.bankCard('6037991820304050'), isFalse);
      expect(Valersi.bankCard('0000000000000000'), isFalse);
      expect(Valersi.bankCard('5029387020305965'), isFalse);
      expect(Valersi.bankCard('6037991199599599'), isFalse);
    });

    test('rejects wrong lengths', () {
      expect(Valersi.bankCard('123'), isFalse);
      expect(Valersi.bankCard('60379911995005901'), isFalse);
      expect(Valersi.bankCard('603799119950059'), isFalse);
      expect(Valersi.bankCard(''), isFalse);
    });

    test('ignores spaces and dashes but no other characters', () {
      expect(Valersi.bankCard('5029-3870-2000-0656'), isTrue);
      expect(Valersi.bankCard('50293870200 00656 '), isTrue);
      expect(Valersi.bankCard('6037991a20304050'), isFalse);
      expect(Valersi.bankCard('6037.9911.9950.0590'), isFalse);
      expect(Valersi.bankCard('abc'), isFalse);
    });

    test('reads Persian digits', () {
      expect(Valersi.bankCard('۷۴۶۵۴۰۰۶۱۲۱۹۶۲۷۴'), isTrue);
    });
  });
}
