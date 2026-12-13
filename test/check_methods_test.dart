import 'package:test/test.dart';
import 'package:valersi/valersi.dart';

void main() {
  group('check methods', () {
    test('national code', () {
      expect(Valersi.checkNationalCode('1653976772'), isNull);
      expect(Valersi.checkNationalCode('۱۶۵۳۹۷۶۷۷۲'), isNull);
      expect(Valersi.checkNationalCode(''), ValidationFailure.empty);
      expect(Valersi.checkNationalCode('123'), ValidationFailure.tooShort);
      expect(
        Valersi.checkNationalCode('12345678901'),
        ValidationFailure.tooLong,
      );
      expect(
        Valersi.checkNationalCode('165397677a'),
        ValidationFailure.invalidCharacters,
      );
      expect(
        Valersi.checkNationalCode('1111111111'),
        ValidationFailure.repeatedDigits,
      );
      expect(
        Valersi.checkNationalCode('1653976773'),
        ValidationFailure.invalidChecksum,
      );
    });

    test('legal ID', () {
      expect(Valersi.checkLegalId('14002022404'), isNull);
      expect(Valersi.checkLegalId(''), ValidationFailure.empty);
      expect(Valersi.checkLegalId('1400'), ValidationFailure.tooShort);
      expect(Valersi.checkLegalId('140020224041'), ValidationFailure.tooLong);
      expect(
        Valersi.checkLegalId('1400202240x'),
        ValidationFailure.invalidCharacters,
      );
      expect(
        Valersi.checkLegalId('14002022401'),
        ValidationFailure.invalidChecksum,
      );
    });

    test('bank card', () {
      expect(Valersi.checkBankCard('6037 9911 9950 0590'), isNull);
      expect(Valersi.checkBankCard('   '), ValidationFailure.empty);
      expect(
        Valersi.checkBankCard('603799119950059'),
        ValidationFailure.tooShort,
      );
      expect(
        Valersi.checkBankCard('60379911995005900'),
        ValidationFailure.tooLong,
      );
      expect(
        Valersi.checkBankCard('6037991199500a90'),
        ValidationFailure.invalidCharacters,
      );
      expect(
        Valersi.checkBankCard('0000000000000000'),
        ValidationFailure.repeatedDigits,
      );
      expect(
        Valersi.checkBankCard('6037991199500591'),
        ValidationFailure.invalidChecksum,
      );
    });

    test('Sheba', () {
      expect(Valersi.checkIban('IR930150000001351800087201'), isNull);
      expect(Valersi.checkIban('IR'), ValidationFailure.empty);
      expect(Valersi.checkIban(''), ValidationFailure.empty);
      expect(Valersi.checkIban('IR9301'), ValidationFailure.tooShort);
      expect(
        Valersi.checkIban('9301500000013518000872011'),
        ValidationFailure.tooLong,
      );
      expect(
        Valersi.checkIban('IR93015000000135180008720a'),
        ValidationFailure.invalidCharacters,
      );
      expect(
        Valersi.checkIban('IR930150000001351800087202'),
        ValidationFailure.invalidChecksum,
      );
    });

    test('postal code', () {
      expect(Valersi.checkPostCode('7133134567'), isNull);
      expect(Valersi.checkPostCode(''), ValidationFailure.empty);
      expect(Valersi.checkPostCode('1234'), ValidationFailure.tooShort);
      expect(Valersi.checkPostCode('71331345677'), ValidationFailure.tooLong);
      expect(
        Valersi.checkPostCode('71331a4567'),
        ValidationFailure.invalidCharacters,
      );
      expect(
        Valersi.checkPostCode('1111111111'),
        ValidationFailure.repeatedDigits,
      );
      expect(
        Valersi.checkPostCode('1234567890'),
        ValidationFailure.invalidFormat,
      );
    });

    test('mobile', () {
      expect(Valersi.checkMobile('09123456789'), isNull);
      expect(Valersi.checkMobile('  '), ValidationFailure.empty);
      expect(Valersi.checkMobile('0912'), ValidationFailure.invalidFormat);
      expect(
        Valersi.checkMobile('09801234567'),
        ValidationFailure.invalidFormat,
      );
    });

    test('email and Gmail', () {
      expect(Valersi.checkEmail('user@example.com'), isNull);
      expect(Valersi.checkEmail(''), ValidationFailure.empty);
      expect(Valersi.checkEmail('user@'), ValidationFailure.invalidFormat);
      expect(Valersi.checkGmail('user@gmail.com'), isNull);
      expect(Valersi.checkGmail(' '), ValidationFailure.empty);
      expect(
        Valersi.checkGmail('user@yahoo.com'),
        ValidationFailure.invalidFormat,
      );
    });

    test('UUID', () {
      expect(Valersi.checkUuid('550e8400-e29b-41d4-a716-446655440000'), isNull);
      expect(Valersi.checkUuid(''), ValidationFailure.empty);
      expect(Valersi.checkUuid('not-a-uuid'), ValidationFailure.invalidFormat);
      expect(
        Valersi.checkUuid('123e4567-e89b-02d3-a456-426614174000'),
        ValidationFailure.invalidFormat,
      );
    });
  });

  group('ValidationFailure', () {
    test('has English and Persian messages for every value', () {
      final persian = RegExp(r'[\u0600-\u06FF]');
      final seen = <String>{};
      for (final failure in ValidationFailure.values) {
        expect(failure.message.isNotEmpty, isTrue);
        expect(persian.hasMatch(failure.persianMessage), isTrue);
        expect(seen.add(failure.message), isTrue);
        expect(seen.add(failure.persianMessage), isTrue);
      }
    });
  });

  group('bool and check methods agree', () {
    test('on assorted inputs', () {
      const inputs = [
        '',
        ' ',
        '0',
        '1653976772',
        '1111111111',
        '6037991199500590',
        'IR930150000001351800087201',
        '7133134567',
        '09123456789',
        'user@gmail.com',
        'user@example.com',
        'a@b',
        '550e8400-e29b-41d4-a716-446655440000',
        '14002022404',
        'abc',
        '۱۶۵۳۹۷۶۷۷۲',
        '1403/05/12',
        '1403/13/12',
      ];
      for (final input in inputs) {
        expect(
          Valersi.nationalCode(input),
          Valersi.checkNationalCode(input) == null,
        );
        expect(Valersi.legalId(input), Valersi.checkLegalId(input) == null);
        expect(Valersi.bankCard(input), Valersi.checkBankCard(input) == null);
        expect(Valersi.iban(input), Valersi.checkIban(input) == null);
        expect(Valersi.postCode(input), Valersi.checkPostCode(input) == null);
        expect(Valersi.mobile(input), Valersi.checkMobile(input) == null);
        expect(Valersi.email(input), Valersi.checkEmail(input) == null);
        expect(Valersi.gmail(input), Valersi.checkGmail(input) == null);
        expect(Valersi.uuid(input), Valersi.checkUuid(input) == null);
        expect(
          Valersi.jalaliDate(input),
          Valersi.checkJalaliDate(input) == null,
        );
      }
    });
  });
}
