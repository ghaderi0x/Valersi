import 'bank_detect_validator.dart';
import 'bank_card_validator.dart';
import 'email_validator.dart';
import 'format_card_number_validator.dart';
import 'format_money_validator.dart';
import 'iban_validator.dart';
import 'is_safe_validator.dart';
import 'jalali_date_validator.dart';
import 'legal_national_id_validator.dart';
import 'mobile_validator.dart';
import 'national_code_validator.dart';
import 'normalize_persian_validator.dart';
import 'persian_words_validator.dart';
import 'post_code_validator.dart';
import 'to_english_numbers_validator.dart';
import 'to_persian_numbers_validator.dart';
import 'uuid_validator.dart';

/// Shortcuts that let you call the Valersi checks straight on a [String].
///
/// ```dart
/// '1653976772'.isNationalCode; // true
/// '۱۲۳۴۵۶۷'.formatMoney(); // ۱,۲۳۴,۵۶۷
/// ```
extension ValersiString on String {
  /// Same as `Valersi.nationalCode`.
  bool get isNationalCode => isValidNationalCode(this);

  /// Same as `Valersi.legalId`.
  bool get isLegalId => isValidLegalId(this);

  /// Same as `Valersi.bankCard`.
  bool get isBankCard => isValidBankCard(this);

  /// Same as `Valersi.iban`.
  bool get isSheba => isValidIban(this);

  /// Same as `Valersi.postCode`.
  bool get isPostCode => isValidPostCode(this);

  /// Same as `Valersi.mobile`.
  bool get isMobile => isValidMobile(this);

  /// Same as `Valersi.email`.
  bool get isEmail => isValidEmail(this);

  /// Same as `Valersi.gmail`.
  bool get isGmail => isValidGmail(this);

  /// Same as `Valersi.uuid`.
  bool get isUuid => isValidUuid(this);

  /// Same as `Valersi.uuidV4`.
  bool get isUuidV4 => isValidUuidV4(this);

  /// Same as `Valersi.jalaliDate`.
  bool get isJalaliDate => isValidJalaliDate(this);

  /// Same as `Valersi.isSafe`.
  bool get isSafe => isSafeInput(this);

  /// Same as `Valersi.bankName`.
  String? get bankName => findBank(this);

  /// Same as `Valersi.toPersianNumbers`.
  String toPersianNumbers() => toPersianDigits(this);

  /// Same as `Valersi.toEnglishNumbers`.
  String toEnglishNumbers() => toEnglishDigits(this);

  /// Same as `Valersi.formatMoney`.
  String formatMoney() => formatAmount(this);

  /// Same as `Valersi.formatCardNumber`.
  String formatCardNumber() => formatCardNumberText(this);

  /// Same as `Valersi.normalizePersian`.
  String normalizePersian() => normalizePersianText(this);

  /// Same as `Valersi.numberToWords`.
  String? numberToWords() => numberToWordsText(this);

  /// Same as `Valersi.wordsToNumber`.
  int? wordsToNumber() => wordsToNumberValue(this);
}
