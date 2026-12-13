import 'package:test/test.dart';
import 'package:valersi/valersi.dart';

void main() {
  group('Persian and Arabic-Indic digits', () {
    test('national code', () {
      expect(Valersi.nationalCode('۱۶۵۳۹۷۶۷۷۲'), isTrue);
      expect(Valersi.nationalCode('١٦٥٣٩٧٦٧٧٢'), isTrue);
      expect(Valersi.nationalCode('۱۶۵۳۹۷۶۷۷۳'), isFalse);
      expect(Valersi.nationalCode('۱۲۳۴۵۶۷۸۹۰'), isFalse);
      expect(Valersi.nationalCode('۱۱۱۱۱۱۱۱۱۱'), isFalse);
    });

    test('legal ID', () {
      expect(Valersi.legalId('۱۴۰۰۲۰۲۲۴۰۴'), isTrue);
      expect(Valersi.legalId('۱۴۰۰۲۰۲۲۴۰۱'), isFalse);
    });

    test('bank card', () {
      expect(Valersi.bankCard('۶۰۳۷۹۹۱۱۹۹۵۰۰۵۹۰'), isTrue);
      expect(Valersi.bankCard('۶۰۳۷ ۹۹۱۱ ۹۹۵۰ ۰۵۹۰'), isTrue);
      expect(Valersi.bankCard('۶۰۳۷۹۹۱۱۹۹۵۰۰۵۹۱'), isFalse);
      expect(Valersi.bankCard('۶۰۳۷۹۹۱۸۲۰۳۰۴۰۵۰'), isFalse);
    });

    test('Sheba', () {
      expect(Valersi.iban('۹۳۰۱۵۰۰۰۰۰۰۱۳۵۱۸۰۰۰۸۷۲۰۱'), isTrue);
      expect(Valersi.iban('IR۹۳۰۱۵۰۰۰۰۰۰۱۳۵۱۸۰۰۰۸۷۲۰۱'), isTrue);
      expect(Valersi.iban('۹۳۰۱۵۰۰۰۰۰۰۱۳۵۱۸۰۰۰۸۷۲۰۲'), isFalse);
    });

    test('postal code', () {
      expect(Valersi.postCode('۷۱۳۳۱۳۴۵۶۷'), isTrue);
      expect(Valersi.postCode('۷۱۳۳۱-۳۴۵۶۷'), isTrue);
      expect(Valersi.postCode('۱۱۱۱۱۱۱۱۱۱'), isFalse);
    });

    test('card formatting keeps the digit style', () {
      expect(
        Valersi.formatCardNumber('۶۰۳۷۹۹۱۱۹۹۵۰۰۵۹۰'),
        '۶۰۳۷ ۹۹۱۱ ۹۹۵۰ ۰۵۹۰',
      );
      expect(
        Valersi.formatCardNumber('٦٠٣٧٩٩١١٩٩٥٠٠٥٩٠'),
        '6037 9911 9950 0590',
      );
    });
  });

  group('Deprecated names', () {
    test('still answer like their replacements', () {
      expect(Valersi.bankCardNO('6037991199500590'), isTrue);
      expect(Valersi.legalNationID('14002022404'), isTrue);
      expect(Valersi.mobileNO('09123456789'), isTrue);
      expect(Valersi.uuidv4('550e8400-e29b-41d4-a716-446655440000'), isTrue);
      expect(Valersi.formatCardNo('6037991199500590'), '6037 9911 9950 0590');
    });
  });
}
