<p align="center">
  <img src="assets/banner.png" alt="Valersi: validate Iranian data the easy way" width="100%">
</p>

<p align="center">
  <a href="https://pub.dev/packages/valersi"><img src="https://img.shields.io/pub/v/valersi.svg" alt="pub package"></a>
  <a href="https://pub.dev/packages/valersi/score"><img src="https://img.shields.io/pub/points/valersi" alt="pub points"></a>
  <a href="https://github.com/ghaderi0x/Valersi/actions/workflows/ci.yml"><img src="https://github.com/ghaderi0x/Valersi/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License: MIT"></a>
</p>

<p align="center"><a href="README.fa.md">فارسی</a></p>

Validators and formatters for the data Iranian apps deal with all the time.
Pure Dart, no dependencies, and it behaves the same on the VM, in Flutter and
on the web.

- **Validate** national codes, legal IDs, bank cards, Sheba numbers, postal
  codes, mobile numbers, emails, UUIDs and Jalali dates.
- **Explain** why a value was rejected, with ready-made Persian and English
  messages for your form fields.
- **Clean up** Persian text and digits, format money and card numbers, and
  write numbers out in Persian words (and read them back).
- **Use it your way** through the `Valersi` class or straight on a `String`.

## Install

```bash
dart pub add valersi
```

or, in a Flutter project:

```bash
flutter pub add valersi
```

## Quick start

```dart
import 'package:valersi/valersi.dart';

void main() {
  print(Valersi.nationalCode('1653976772'));
  print(Valersi.bankName('6037991199500590'));
  print(Valersi.numberToWords('2500'));
  print('1403/12/30'.isJalaliDate);
}
```

There is a longer example in [example/main.dart](example/main.dart).

## Validators

| Method | What it checks | Example | Result |
|--------|----------------|---------|--------|
| `nationalCode` | 10-digit national code | `Valersi.nationalCode('1653976772')` | `true` |
| `legalId` | 11-digit legal entity ID | `Valersi.legalId('14002022404')` | `true` |
| `bankCard` | 16-digit card number (Luhn) | `Valersi.bankCard('6037991199500590')` | `true` |
| `iban` | Sheba number, with or without `IR` | `Valersi.iban('IR930150000001351800087201')` | `true` |
| `postCode` | 10-digit postal code | `Valersi.postCode('7133134567')` | `true` |
| `mobile` | Mobile number in any common form | `Valersi.mobile('+989123456789')` | `true` |
| `email` | Well-formed email address | `Valersi.email('test@example.com')` | `true` |
| `gmail` | Gmail address only | `Valersi.gmail('test@gmail.com')` | `true` |
| `uuid` | UUID, versions 1 to 8 | `Valersi.uuid('550e8400-e29b-41d4-a716-446655440000')` | `true` |
| `uuidV4` | UUID, version 4 only | `Valersi.uuidV4('550e8400-e29b-41d4-a716-446655440000')` | `true` |
| `jalaliDate` | Real Jalali date, leap years included | `Valersi.jalaliDate('1403/12/30')` | `true` |

## Know why a value was rejected

Every validator above that checks a number or a date has a `check…` twin that
returns `null` when the value is fine and a `ValidationFailure` when it is not.

```dart
Valersi.checkNationalCode('1653976772');
Valersi.checkNationalCode('1111111111');
Valersi.checkNationalCode('165397677');
Valersi.checkNationalCode('1653976773');
```

The four calls give `null`, `ValidationFailure.repeatedDigits`,
`ValidationFailure.tooShort` and `ValidationFailure.invalidChecksum`.

Each failure carries a `message` in English and a `persianMessage`, so a Flutter
field needs one line:

```dart
TextFormField(
  validator: (value) => Valersi.checkNationalCode(value ?? '')?.persianMessage,
)
```

| Failure | Meaning |
|---------|---------|
| `empty` | Nothing was entered |
| `tooShort`, `tooLong` | Wrong number of digits |
| `invalidCharacters` | Something other than digits |
| `repeatedDigits` | One digit repeated, like `1111111111` |
| `invalidChecksum` | The check digits do not match |
| `invalidFormat` | The shape is wrong (mobile, email, UUID, postal code, date) |
| `invalidMonth`, `invalidDay` | The date does not exist |

Available as `checkNationalCode`, `checkLegalId`, `checkBankCard`, `checkIban`,
`checkPostCode`, `checkMobile`, `checkEmail`, `checkGmail`, `checkUuid` and
`checkJalaliDate`.

## Persian text and numbers

| Method | What it does | Example | Result |
|--------|--------------|---------|--------|
| `normalizePersian` | Fixes Arabic letters, digits, spaces and half-spaces | `Valersi.normalizePersian('كتاب يك')` | `کتاب یک` |
| `toPersianNumbers` | Latin digits to Persian digits | `Valersi.toPersianNumbers('123456')` | `۱۲۳۴۵۶` |
| `toEnglishNumbers` | Persian and Arabic-Indic digits to Latin | `Valersi.toEnglishNumbers('۱۲۳۴۵۶')` | `123456` |
| `formatMoney` | Thousands separators | `Valersi.formatMoney('12500000')` | `12,500,000` |
| `formatCardNumber` | Groups a card number in fours | `Valersi.formatCardNumber('6037991199500590')` | `6037 9911 9950 0590` |
| `numberToWords` | Number to Persian words | `Valersi.numberToWords('2500')` | `دو هزار و پانصد` |
| `wordsToNumber` | Persian words to number | `Valersi.wordsToNumber('دو میلیون و سیصد هزار')` | `2300000` |
| `bankName` | Bank behind a card or Sheba number | `Valersi.bankName('6037991199500590')` | `ملی ایران` |

`numberToWords` handles up to 15 whole digits, negative numbers and decimals
(`Valersi.numberToWords('2.5')` gives `دو و پنج دهم`). `wordsToNumber` also
reads the way big amounts are said out loud, such as `هزار میلیارد`.

`normalizePersian` turns Arabic `ي`, `ى` and `ك` into `ی` and `ک`, Arabic-Indic
digits into Persian ones, removes diacritics and tatweel, swaps odd spaces for
normal ones, tidies zero-width non-joiners and collapses repeated spaces.

## Straight on a String

Add `import 'package:valersi/valersi.dart';` and the checks are available on any
string:

```dart
'1653976772'.isNationalCode;
'09123456789'.isMobile;
'1403/05/12'.isJalaliDate;
'۱۲۳۴۵۶۷'.formatMoney();
'كتاب'.normalizePersian();
'2500'.numberToWords();
```

The getters are `isNationalCode`, `isLegalId`, `isBankCard`, `isSheba`,
`isPostCode`, `isMobile`, `isEmail`, `isGmail`, `isUuid`, `isUuidV4`,
`isJalaliDate`, `isSafe` and `bankName`. The methods are `toPersianNumbers()`,
`toEnglishNumbers()`, `formatMoney()`, `formatCardNumber()`,
`normalizePersian()`, `numberToWords()` and `wordsToNumber()`.

If another package already defines the same names on `String`, import Valersi
with `hide ValersiString` and keep using the `Valersi` class.

## Good to know

- Checksum validators only tell you that a number is well formed. They cannot
  tell you that it belongs to a real person, company or account.
- Everything that takes a number also takes Persian and Arabic-Indic digits, so
  `Valersi.nationalCode('۱۶۵۳۹۷۶۷۷۲')` works.
- `nationalCode` rejects codes made of one repeated digit, even though some of
  them pass the checksum.
- `postCode` follows the Iran Post format rules: no `0` or `2` in the first four
  digits, a fifth digit other than `0`, `2` or `5`, no `2` anywhere after that,
  and the first four digits not all the same.
- `mobile` accepts `09123456789`, `9123456789`, `989123456789`,
  `+989123456789` and `00989123456789`, with optional spaces or dashes. Only
  prefixes that Iranian operators use are accepted.
- `jalaliDate` uses the 33-year rule for leap years, which matches the official
  calendar for current years.
- `email` is a practical format check, not a full RFC 5322 parser.
- `bankName` returns `null` when the bank is unknown or the input is neither 16
  nor 24 digits long. Bank lists change over time, so unusual cards may need a
  newer release.
- `formatMoney` keeps a leading minus sign and any decimal part, and answers in
  Persian digits when the input contained any.
- `isEnglish` is true when the text has a Latin letter, digit or hyphen, and
  `isPersian` is true when it has any Persian or Arabic-script character. Both
  look for at least one match, not for the whole text.
- `isSafe` is a quick filter, not a security feature. Use parameterised queries
  and proper escaping for the real thing.
- Everything works on the web too. The test suite runs on the VM and in Chrome.

## Renamed methods

These still work but are deprecated and will be removed in a future major
version.

| Old name | New name |
|----------|----------|
| `bankCardNO` | `bankCard` |
| `legalNationID` | `legalId` |
| `mobileNO` | `mobile` |
| `uuidv4` | `uuidV4` |
| `formatCardNo` | `formatCardNumber` |
| `bankDetect` | `bankName` (returns `null` instead of `Unknown Bank` or `Invalid`) |

## Contributing

Issues and pull requests are welcome. Before sending one, run:

```bash
dart format .
dart analyze
dart test
dart test -p chrome
```

## License

MIT. See [LICENSE](LICENSE).

Made by AmirMohammad Ghaderi, ghaderi.dev404@gmail.com.
