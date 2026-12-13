import 'package:test/test.dart';
import 'package:valersi/valersi.dart';

void main() {
  group('Valersi.formatMoney', () {
    test('adds thousands separators', () {
      expect(Valersi.formatMoney('1234567'), '1,234,567');
      expect(Valersi.formatMoney('1000'), '1,000');
      expect(Valersi.formatMoney('999'), '999');
      expect(Valersi.formatMoney('1000000'), '1,000,000');
      expect(Valersi.formatMoney('123456789012345'), '123,456,789,012,345');
    });

    test('keeps Persian digits when the input uses them', () {
      expect(Valersi.formatMoney('۱۲۳۴۵۶۷'), '۱,۲۳۴,۵۶۷');
      expect(Valersi.formatMoney('۱۲۳۴'), '۱,۲۳۴');
      expect(Valersi.formatMoney('۱2۳4567'), '۱,۲۳۴,۵۶۷');
    });

    test('understands Arabic-Indic digits', () {
      expect(Valersi.formatMoney('٤٥٦٧٨'), '45,678');
    });

    test('returns 0 when there are no digits', () {
      expect(Valersi.formatMoney(''), '0');
      expect(Valersi.formatMoney('   '), '0');
      expect(Valersi.formatMoney('-'), '0');
      expect(Valersi.formatMoney('abc'), '0');
      expect(Valersi.formatMoney('€¥£'), '0');
      expect(Valersi.formatMoney('....'), '0');
    });

    test('ignores surrounding junk and existing separators', () {
      expect(Valersi.formatMoney('   123456   '), '123,456');
      expect(Valersi.formatMoney('**1,234**'), '1,234');
      expect(Valersi.formatMoney('1,234,567'), '1,234,567');
    });

    test('keeps the decimal part', () {
      expect(Valersi.formatMoney('12.50'), '12.50');
      expect(Valersi.formatMoney('23,344.66'), '23,344.66');
      expect(Valersi.formatMoney('1234567.891'), '1,234,567.891');
      expect(Valersi.formatMoney('12.34.56'), '12.34');
      expect(Valersi.formatMoney('۱۲۳۴٫۵'), '۱,۲۳۴.۵');
      expect(Valersi.formatMoney('.5'), '0.5');
      expect(Valersi.formatMoney('12.'), '12');
    });

    test('keeps a leading minus sign', () {
      expect(Valersi.formatMoney('-5000'), '-5,000');
      expect(Valersi.formatMoney('  -۱۲۳۴۵۶'), '-۱۲۳,۴۵۶');
      expect(Valersi.formatMoney('-0'), '0');
      expect(Valersi.formatMoney('-0.0'), '0.0');
      expect(Valersi.formatMoney('-0.5'), '-0.5');
    });

    test('drops leading zeros', () {
      expect(Valersi.formatMoney('000123'), '123');
      expect(Valersi.formatMoney('0000'), '0');
      expect(Valersi.formatMoney('0'), '0');
      expect(Valersi.formatMoney('5'), '5');
      expect(Valersi.formatMoney('42'), '42');
    });
  });
}
