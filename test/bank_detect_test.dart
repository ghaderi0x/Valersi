import 'package:test/test.dart';
import 'package:valersi/valersi.dart';

void main() {
  group('Valersi.bankName', () {
    test('names the bank from a card number', () {
      expect(Valersi.bankName('6037991199500590'), 'ملی ایران');
      expect(Valersi.bankName('5022297000154406'), 'پاسارگاد');
      expect(Valersi.bankName('5022-2970-0015-4406'), 'پاسارگاد');
      expect(Valersi.bankName('6037 6912 3456 7890'), 'صادرات');
      expect(Valersi.bankName('6037701234567890'), 'کشاورزی');
      expect(Valersi.bankName('5057851234567890'), 'ایران زمین');
      expect(Valersi.bankName('6063731234567890'), 'مهر ایران');
      expect(Valersi.bankName('5894631234567890'), 'رفاه');
    });

    test('names the bank from a Sheba number', () {
      expect(Valersi.bankName('180170000000205511280008'), 'ملی ایران');
      expect(Valersi.bankName('890190000000104440444000'), 'صادرات');
      expect(Valersi.bankName('890190000000 104440444000 '), 'صادرات');
      expect(Valersi.bankName('IR930150000001351800087201'), 'سپه');
    });

    test('reads Persian digits', () {
      expect(Valersi.bankName('۶۰۳۷۹۹۱۱۹۹۵۰۰۵۹۰'), 'ملی ایران');
      expect(Valersi.bankName('IR۱۸۰۱۷۰۰۰۰۰۰۰۲۰۵۵۱۱۲۸۰۰۰۸'), 'ملی ایران');
    });

    test('uses the right name for the Sheba codes that were once mixed up', () {
      expect(Valersi.bankName('930600000000000000000000'), 'مهر ایران');
      expect(Valersi.bankName('930620000000000000000000'), 'آینده');
      expect(Valersi.bankName('930650000000000000000000'), 'حکمت ایرانیان');
      expect(Valersi.bankName('930750000000000000000000'), 'ملل');
      expect(Valersi.bankName('930520000000000000000000'), 'قوامین');
    });

    test('never returns a name with stray whitespace', () {
      for (final input in [
        '6037691234567890',
        '6037991234567890',
        '930190000000000000000000',
      ]) {
        final name = Valersi.bankName(input)!;
        expect(name, name.trim());
      }
    });

    test('returns null for unrecognised codes', () {
      expect(Valersi.bankName('1234297000154406'), isNull);
      expect(Valersi.bankName('123450000000205511280008'), isNull);
      expect(Valersi.bankName('0000000000000000'), isNull);
    });

    test('returns null for any other length', () {
      expect(Valersi.bankName('1234'), isNull);
      expect(Valersi.bankName('60379911995005900'), isNull);
      expect(Valersi.bankName('603799119950059'), isNull);
      expect(Valersi.bankName(''), isNull);
      expect(Valersi.bankName('abc'), isNull);
    });
  });

  group('Valersi.bankDetect', () {
    test('keeps answering with text', () {
      expect(Valersi.bankDetect('6037991199500590'), 'ملی ایران');
      expect(Valersi.bankDetect('1234297000154406'), 'Unknown Bank');
      expect(Valersi.bankDetect('123450000000205511280008'), 'Unknown Bank');
      expect(Valersi.bankDetect('1234'), 'Invalid');
      expect(Valersi.bankDetect('603799119950059'), 'Invalid');
      expect(Valersi.bankDetect(''), 'Invalid');
    });
  });
}
