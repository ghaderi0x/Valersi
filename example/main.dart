import 'package:valersi/valersi.dart';

void main() {
  const card = '6037991199500590';
  print('Card: ${Valersi.formatCardNumber(card)}');
  print('Valid: ${Valersi.bankCard(card)}');
  print('Bank: ${Valersi.bankName(card)}');

  const sheba = 'IR180170000000205511280008';
  print('Sheba valid: ${Valersi.iban(sheba)}');
  print('Sheba bank: ${Valersi.bankName(sheba)}');

  print('National code: ${Valersi.nationalCode('1653976772')}');
  print('Persian digits: ${Valersi.nationalCode('۱۶۵۳۹۷۶۷۷۲')}');
  print('Legal ID: ${Valersi.legalId('14002022404')}');
  print('Post code: ${Valersi.postCode('7133134567')}');
  print('Mobile: ${Valersi.mobile('+98 912 345 6789')}');
  print('Email: ${Valersi.email('example@gmail.com')}');
  print('Gmail: ${Valersi.gmail('example@yahoo.com')}');

  const id = '123e4567-e89b-12d3-a456-426614174000';
  print('UUID: ${Valersi.uuid(id)}, v4: ${Valersi.uuidV4(id)}');

  final failure = Valersi.checkNationalCode('1653976773');
  print('Why it failed: ${failure?.message}');
  print('In Persian: ${failure?.persianMessage}');

  print('Jalali date: ${Valersi.jalaliDate('1403/12/30')}');
  print('Not a leap year: ${Valersi.jalaliDate('1404/12/30')}');

  print(Valersi.toPersianNumbers('Room 1403'));
  print(Valersi.toEnglishNumbers('۰۹۱۲۱۲۳۴۵۶۷'));
  print(Valersi.formatMoney('160000'));
  print(Valersi.formatMoney('۱۶۰۰۰۰۰.۵۰'));

  print(Valersi.numberToWords('2500'));
  print(Valersi.numberToWords('2.5'));
  print(Valersi.wordsToNumber('دو میلیون و سیصد هزار'));
  print(Valersi.normalizePersian('كتاب يك'));

  print('On a String: ${'1653976772'.isNationalCode}');
  print('On a String: ${'۱۲۳۴۵۶۷'.formatMoney()}');

  print('Has Persian: ${Valersi.isPersian('سلام')}');
  print('Has English: ${Valersi.isEnglish('سلام')}');
  print('Safe: ${Valersi.isSafe("x'); DROP TABLE users; --")}');
}
