/// Validators and formatters for the data Iranian apps deal with every day:
/// national codes, Sheba numbers, bank cards, postal codes, mobile numbers,
/// Persian digits and more.
///
/// Everything lives on the [Valersi] class:
///
/// ```dart
/// import 'package:valersi/valersi.dart';
///
/// Valersi.nationalCode('1653976772'); // true
/// Valersi.bankName('6037991199500590'); // ملی ایران
/// Valersi.formatMoney('۱۲۵۰۰۰۰۰'); // ۱۲,۵۰۰,۰۰۰
/// ```
///
/// Validators that take numbers also accept Persian and Arabic-Indic digits.
///
/// The same checks are available straight on strings through [ValersiString],
/// and the `check…` methods tell you why an input was rejected through
/// [ValidationFailure].
library;

import 'src/bank_card_validator.dart' hide checkBankCard;
import 'src/bank_detect_validator.dart';
import 'src/checks.dart' as checks;
import 'src/email_validator.dart' hide checkEmail, checkGmail;
import 'src/format_card_number_validator.dart';
import 'src/format_money_validator.dart';
import 'src/iban_validator.dart' hide checkIban;
import 'src/is_english_validator.dart';
import 'src/is_persian_validator.dart';
import 'src/is_safe_validator.dart';
import 'src/jalali_date_validator.dart' hide checkJalaliDate;
import 'src/legal_national_id_validator.dart' hide checkLegalId;
import 'src/mobile_validator.dart' hide checkMobile;
import 'src/national_code_validator.dart' hide checkNationalCode;
import 'src/normalize_persian_validator.dart';
import 'src/persian_words_validator.dart';
import 'src/post_code_validator.dart' hide checkPostCode;
import 'src/to_english_numbers_validator.dart';
import 'src/to_persian_numbers_validator.dart';
import 'src/uuid_validator.dart' hide checkUuid;
import 'src/validation_failure.dart';

export 'src/string_extensions.dart' show ValersiString;
export 'src/validation_failure.dart' show ValidationFailure;

/// Static validators and formatters for Iranian data.
///
/// The class cannot be instantiated, call the methods directly, for example
/// `Valersi.nationalCode('1653976772')`.
class Valersi {
  Valersi._();

  /// Checks a 10-digit national code (کد ملی), including its check digit.
  ///
  /// Codes made of one repeated digit, such as `1111111111`, are rejected.
  static bool nationalCode(String input) => isValidNationalCode(input);

  /// Checks an 11-digit legal entity ID (شناسه ملی حقوقی).
  static bool legalId(String input) => isValidLegalId(input);

  /// Old name of [legalId].
  @Deprecated('Use legalId instead.')
  static bool legalNationID(String input) => isValidLegalId(input);

  /// Checks a 16-digit bank card number with the Luhn algorithm.
  ///
  /// Spaces and dashes are ignored.
  static bool bankCard(String input) => isValidBankCard(input);

  /// Old name of [bankCard].
  @Deprecated('Use bankCard instead.')
  static bool bankCardNO(String input) => isValidBankCard(input);

  /// Checks a Sheba number (شماره شبا).
  ///
  /// The `IR` prefix is optional and spaces or dashes are ignored.
  static bool iban(String input) => isValidIban(input);

  /// Checks a 10-digit postal code (کد پستی) against the Iran Post format
  /// rules.
  ///
  /// Spaces and dashes are ignored.
  static bool postCode(String input) => isValidPostCode(input);

  /// Checks an Iranian mobile number.
  ///
  /// Accepts `09123456789`, `9123456789`, `989123456789`, `+989123456789` and
  /// `00989123456789`, with optional spaces, dashes or parentheses. Only
  /// prefixes used by Iranian operators are accepted.
  static bool mobile(String input) => isValidMobile(input);

  /// Old name of [mobile].
  @Deprecated('Use mobile instead.')
  static bool mobileNO(String input) => isValidMobile(input);

  /// Checks that the text is a well-formed email address.
  ///
  /// This is a practical check, not a full RFC 5322 parser. Use [gmail] to
  /// accept Gmail addresses only.
  static bool email(String input) => isValidEmail(input);

  /// Checks that the text is a well-formed `gmail.com` address.
  static bool gmail(String input) => isValidGmail(input);

  /// Checks a UUID of version 1 to 8, with or without hyphens.
  ///
  /// The nil and max UUIDs are accepted too.
  static bool uuid(String input) => isValidUuid(input);

  /// Checks a UUID and requires it to be version 4.
  static bool uuidV4(String input) => isValidUuidV4(input);

  /// Old name of [uuidV4].
  @Deprecated('Use uuidV4 instead.')
  static bool uuidv4(String input) => isValidUuidV4(input);

  /// Returns the Persian name of the bank behind a 16-digit card number or a
  /// 24-digit Sheba number, or `null` when the bank is unknown or the input has
  /// any other length.
  static String? bankName(String input) => findBank(input);

  /// Same lookup as [bankName], but answers with text instead of `null`.
  ///
  /// Returns `Unknown Bank` for unrecognised codes and `Invalid` when the input
  /// is not 16 or 24 digits long.
  @Deprecated('Use bankName instead.')
  static String bankDetect(String input) => detectBank(input);

  /// Groups a card number in fours, like `6037 9911 9950 0590`.
  ///
  /// Anything that is not a digit is dropped. Persian digits stay Persian.
  static String formatCardNumber(String input) => formatCardNumberText(input);

  /// Old name of [formatCardNumber].
  @Deprecated('Use formatCardNumber instead.')
  static String formatCardNo(String input) => formatCardNumberText(input);

  /// Adds thousands separators to an amount.
  ///
  /// A leading minus sign and a decimal part are kept, leading zeros are
  /// dropped, and the result uses Persian digits when the input did. Returns
  /// `0` when the input has no digits.
  static String formatMoney(String input) => formatAmount(input);

  /// Replaces Latin digits with Persian ones.
  static String toPersianNumbers(String input) => toPersianDigits(input);

  /// Replaces Persian and Arabic-Indic digits with Latin ones.
  static String toEnglishNumbers(String input) => toEnglishDigits(input);

  /// Checks a Jalali (Shamsi) date written as `1403/05/12`, `1403-5-12`,
  /// `1403.05.12` or `14030512`.
  ///
  /// Months 1 to 6 have 31 days, months 7 to 11 have 30, and Esfand has 29 or
  /// 30 depending on the leap year (33-year rule).
  static bool jalaliDate(String input) => isValidJalaliDate(input);

  /// Like [nationalCode], but tells you why the code was rejected.
  ///
  /// Returns `null` when the code is valid.
  static ValidationFailure? checkNationalCode(String input) =>
      checks.checkNationalCode(input);

  /// Like [legalId], but tells you why the ID was rejected.
  ///
  /// Returns `null` when the ID is valid.
  static ValidationFailure? checkLegalId(String input) =>
      checks.checkLegalId(input);

  /// Like [bankCard], but tells you why the number was rejected.
  ///
  /// Returns `null` when the number is valid.
  static ValidationFailure? checkBankCard(String input) =>
      checks.checkBankCard(input);

  /// Like [iban], but tells you why the Sheba number was rejected.
  ///
  /// Returns `null` when the number is valid.
  static ValidationFailure? checkIban(String input) => checks.checkIban(input);

  /// Like [postCode], but tells you why the code was rejected.
  ///
  /// Returns `null` when the code is valid.
  static ValidationFailure? checkPostCode(String input) =>
      checks.checkPostCode(input);

  /// Like [mobile], but tells you why the number was rejected.
  ///
  /// Returns `null` when the number is valid.
  static ValidationFailure? checkMobile(String input) =>
      checks.checkMobile(input);

  /// Like [email], but tells you why the address was rejected.
  ///
  /// Returns `null` when the address is valid.
  static ValidationFailure? checkEmail(String input) =>
      checks.checkEmail(input);

  /// Like [gmail], but tells you why the address was rejected.
  ///
  /// Returns `null` when the address is valid.
  static ValidationFailure? checkGmail(String input) =>
      checks.checkGmail(input);

  /// Like [uuid], but tells you why the text was rejected.
  ///
  /// Returns `null` when the UUID is valid.
  static ValidationFailure? checkUuid(String input) => checks.checkUuid(input);

  /// Like [jalaliDate], but tells you why the date was rejected.
  ///
  /// Returns `null` when the date is valid.
  static ValidationFailure? checkJalaliDate(String input) =>
      checks.checkJalaliDate(input);

  /// Writes a number out in Persian words.
  ///
  /// `Valersi.numberToWords('1234')` gives `هزار و دویست و سی و چهار`. Accepts
  /// any digit style, thousands separators, a leading minus sign and a decimal
  /// part (`2.5` becomes `دو و پنج دهم`). Supports up to 15 whole digits and 9
  /// decimals, and returns `null` for anything else.
  static String? numberToWords(String input) => numberToWordsText(input);

  /// Reads a number written in Persian words, the reverse of [numberToWords].
  ///
  /// `Valersi.wordsToNumber('دو میلیون و سیصد هزار')` gives `2300000`. Handles
  /// whole numbers up to `999999999999999` and a leading `منفی`. Returns `null`
  /// when the text is not a number in words.
  static int? wordsToNumber(String input) => wordsToNumberValue(input);

  /// Cleans up Persian text.
  ///
  /// Turns Arabic `ي`, `ى` and `ك` into `ی` and `ک`, Arabic-Indic digits into
  /// Persian ones, removes diacritics and tatweel, replaces odd spaces with
  /// normal ones, tidies zero-width non-joiners and collapses repeated spaces.
  static String normalizePersian(String input) => normalizePersianText(input);

  /// Whether the text contains at least one Latin letter, digit or hyphen.
  static bool isEnglish(String input) => containsEnglish(input);

  /// Whether the text contains at least one Persian or Arabic-script character.
  static bool isPersian(String input) => containsPersian(input);

  /// Whether the text is free of a small set of characters that often cause
  /// trouble in SQL, HTML and shells, such as quotes, brackets, `;` and `--`.
  ///
  /// This is a quick filter, not a substitute for parameterised queries and
  /// proper escaping.
  static bool isSafe(String input) => isSafeInput(input);
}
