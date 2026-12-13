import 'package:test/test.dart';
import 'package:valersi/valersi.dart';

void main() {
  group('Valersi.normalizePersian', () {
    test('turns Arabic letters into Persian ones', () {
      expect(Valersi.normalizePersian('كتاب'), 'کتاب');
      expect(Valersi.normalizePersian('يك'), 'یک');
      expect(Valersi.normalizePersian('مصطفى'), 'مصطفی');
      expect(Valersi.normalizePersian('رحمة'), 'رحمه');
    });

    test('turns Arabic-Indic digits into Persian digits', () {
      expect(Valersi.normalizePersian('٠١٢٣٤٥٦٧٨٩'), '۰۱۲۳۴۵۶۷۸۹');
      expect(Valersi.normalizePersian('سال ١٤٠٣'), 'سال ۱۴۰۳');
      expect(Valersi.normalizePersian('Room 123'), 'Room 123');
    });

    test('removes diacritics and tatweel', () {
      expect(Valersi.normalizePersian('مُحَمَّد'), 'محمد');
      expect(Valersi.normalizePersian('سلـــام'), 'سلام');
    });

    test('tidies spaces', () {
      expect(Valersi.normalizePersian('  سلام    دنیا  '), 'سلام دنیا');
      expect(Valersi.normalizePersian('a\u00A0b'), 'a b');
      expect(Valersi.normalizePersian('a\tb'), 'a\tb');
      expect(Valersi.normalizePersian('a\n\nb'), 'a\n\nb');
      expect(Valersi.normalizePersian('a \t b'), 'a b');
    });

    test('tidies zero-width non-joiners', () {
      expect(Valersi.normalizePersian('می\u200C\u200Cخواهم'), 'می\u200Cخواهم');
      expect(Valersi.normalizePersian('\u200Cسلام\u200C'), 'سلام');
      expect(Valersi.normalizePersian('سلام \u200C دنیا'), 'سلام دنیا');
      expect(Valersi.normalizePersian('می\u200Cخواهم'), 'می\u200Cخواهم');
    });

    test('leaves clean text and empty text alone', () {
      expect(Valersi.normalizePersian('سلام دنیا'), 'سلام دنیا');
      expect(Valersi.normalizePersian(''), '');
      expect(Valersi.normalizePersian('   '), '');
      expect(Valersi.normalizePersian('Hello, world!'), 'Hello, world!');
    });
  });
}
