import 'package:test/test.dart';
import 'package:valersi/valersi.dart';

void main() {
  group('Valersi.toEnglishNumbers', () {
    test('converts Persian digits', () {
      expect(Valersi.toEnglishNumbers('۰۱۲۳۴۵۶۷۸۹'), '0123456789');
      expect(
        Valersi.toEnglishNumbers('قیمت: ۱۲,۵۰۰ تومان'),
        'قیمت: 12,500 تومان',
      );
      expect(Valersi.toEnglishNumbers('سال ۱۴۰۳'), 'سال 1403');
      expect(Valersi.toEnglishNumbers('0123456789'), '0123456789');
      expect(Valersi.toEnglishNumbers('Price: 12,500'), 'Price: 12,500');
    });

    test('converts Arabic-Indic digits', () {
      expect(Valersi.toEnglishNumbers('٠١٢٣٤٥٦٧٨٩'), '0123456789');
      expect(Valersi.toEnglishNumbers('٠٩١٢'), '0912');
    });

    test('handles all three digit styles in one string', () {
      expect(Valersi.toEnglishNumbers('۱۲3۴۵۶۷۸۹0'), '1234567890');
      expect(Valersi.toEnglishNumbers('۱٢3'), '123');
      expect(
        Valersi.toEnglishNumbers('شماره: ۰۹۱۲-۱۲۳۴۵۶۷'),
        'شماره: 0912-1234567',
      );
    });

    test('leaves everything else alone', () {
      expect(
        Valersi.toEnglishNumbers('سلام! @ #  % ^ & * ( ) _ +'),
        'سلام! @ #  % ^ & * ( ) _ +',
      );
      expect(
        Valersi.toEnglishNumbers('تاریخ: ۱۴۰۳/۰۵/۱۵'),
        'تاریخ: 1403/05/15',
      );
      expect(Valersi.toEnglishNumbers(''), '');
      expect(Valersi.toEnglishNumbers('   '), '   ');
      expect(Valersi.toEnglishNumbers('\t\n\r'), '\t\n\r');
    });

    test('works on long strings', () {
      expect(
        Valersi.toEnglishNumbers('۰' * 500 + '۱۲۳۴۵۶۷۸۹'),
        '0' * 500 + '123456789',
      );
    });
  });
}
