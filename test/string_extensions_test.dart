import 'package:test/test.dart';
import 'package:valersi/valersi.dart';

void main() {
  group('String extensions', () {
    test('validators', () {
      expect('1653976772'.isNationalCode, isTrue);
      expect('1111111111'.isNationalCode, isFalse);
      expect('14002022404'.isLegalId, isTrue);
      expect('6037991199500590'.isBankCard, isTrue);
      expect('IR930150000001351800087201'.isSheba, isTrue);
      expect('7133134567'.isPostCode, isTrue);
      expect('+989123456789'.isMobile, isTrue);
      expect('user@example.com'.isEmail, isTrue);
      expect('user@example.com'.isGmail, isFalse);
      expect('user@gmail.com'.isGmail, isTrue);
      expect('550e8400-e29b-41d4-a716-446655440000'.isUuid, isTrue);
      expect('550e8400-e29b-41d4-a716-446655440000'.isUuidV4, isTrue);
      expect('1403/05/12'.isJalaliDate, isTrue);
      expect('hello world'.isSafe, isTrue);
      expect(
        "it's"
                '; DROP'
            .isSafe,
        isFalse,
      );
    });

    test('lookups and formatting', () {
      expect('6037991199500590'.bankName, 'ملی ایران');
      expect('1234'.bankName, isNull);
      expect('123456'.toPersianNumbers(), '۱۲۳۴۵۶');
      expect('۱۲۳۴۵۶'.toEnglishNumbers(), '123456');
      expect('1234567'.formatMoney(), '1,234,567');
      expect('۱۲۳۴۵۶۷'.formatMoney(), '۱,۲۳۴,۵۶۷');
      expect('6037991199500590'.formatCardNumber(), '6037 9911 9950 0590');
      expect('كتاب'.normalizePersian(), 'کتاب');
      expect('2300000'.numberToWords(), 'دو میلیون و سیصد هزار');
      expect('بیست و پنج'.wordsToNumber(), 25);
      expect('abc'.numberToWords(), isNull);
      expect('abc'.wordsToNumber(), isNull);
    });

    test('agree with the Valersi class', () {
      const inputs = ['', '1653976772', '09123456789', 'user@gmail.com', '۱۲۳'];
      for (final input in inputs) {
        expect(input.isNationalCode, Valersi.nationalCode(input));
        expect(input.isMobile, Valersi.mobile(input));
        expect(input.isEmail, Valersi.email(input));
        expect(input.isGmail, Valersi.gmail(input));
        expect(input.toEnglishNumbers(), Valersi.toEnglishNumbers(input));
        expect(input.formatMoney(), Valersi.formatMoney(input));
      }
    });
  });
}
