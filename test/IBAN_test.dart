import 'package:test/test.dart';
import 'package:valersi/valersi.dart';

void main() {
  group('Valersi.iban', () {
    test('accepts valid Sheba numbers', () {
      expect(Valersi.iban('930150000001351800087201'), isTrue);
      expect(Valersi.iban('890190000000104440444000'), isTrue);
      expect(Valersi.iban('950530000002400402064606'), isTrue);
      expect(Valersi.iban('180170000000205511280008'), isTrue);
    });

    test('accepts the IR prefix, spaces and dashes', () {
      expect(Valersi.iban('IR930150000001351800087201'), isTrue);
      expect(Valersi.iban('IR710570029971601460641001'), isTrue);
      expect(Valersi.iban('ir930150000001351800087201'), isTrue);
      expect(Valersi.iban('IR93 0150 0000 0135 1800 0872 01'), isTrue);
      expect(Valersi.iban('93-0150-0000-0135-1800-0872-01'), isTrue);
    });

    test('rejects invalid Sheba numbers', () {
      expect(Valersi.iban('000000000000000000000000'), isFalse);
      expect(Valersi.iban('IR710570029971601460641002'), isFalse);
      expect(Valersi.iban('123456789012345678901234'), isFalse);
      expect(Valersi.iban('930150000001351800087202'), isFalse);
      expect(Valersi.iban('IR930150000001351800087202'), isFalse);
    });

    test('rejects wrong lengths and stray characters', () {
      expect(Valersi.iban('93015000000135180008720'), isFalse);
      expect(Valersi.iban('9301500000013518000872011'), isFalse);
      expect(Valersi.iban('93015000000135180008720a'), isFalse);
      expect(Valersi.iban('IR'), isFalse);
      expect(Valersi.iban(''), isFalse);
    });
  });
}
