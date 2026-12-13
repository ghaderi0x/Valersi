import 'package:test/test.dart';
import 'package:valersi/valersi.dart';

void main() {
  group('Valersi.legalId', () {
    test('accepts valid IDs', () {
      expect(Valersi.legalId('14002022404'), isTrue);
      expect(Valersi.legalId('14001949338'), isTrue);
      expect(Valersi.legalId('10861677542'), isTrue);
      expect(Valersi.legalId('10100426424'), isTrue);
      expect(Valersi.legalId('14000290195'), isTrue);
    });

    test('rejects invalid IDs', () {
      expect(Valersi.legalId('14002022401'), isFalse);
      expect(Valersi.legalId('12345678901'), isFalse);
      expect(Valersi.legalId('00000000000'), isFalse);
      expect(Valersi.legalId('9999999999'), isFalse);
      expect(Valersi.legalId('1400202240'), isFalse);
      expect(Valersi.legalId('140020224041'), isFalse);
      expect(Valersi.legalId('1400202240a'), isFalse);
      expect(Valersi.legalId(''), isFalse);
    });
  });
}
