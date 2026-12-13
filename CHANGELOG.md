## 1.1.0

New:

- `jalaliDate` and `checkJalaliDate` validate Jalali dates, leap years included.
- `numberToWords` writes a number in Persian words and `wordsToNumber` reads it
  back, including big amounts like `هزار میلیارد`.
- `normalizePersian` cleans up Arabic letters, digits, diacritics, odd spaces
  and zero-width non-joiners.
- `check…` methods for national code, legal ID, bank card, Sheba, postal code,
  mobile, email, Gmail, UUID and Jalali date. They return a `ValidationFailure`
  with an English `message` and a Persian `persianMessage`, or `null` when the
  value is valid.
- String extensions such as `'1653976772'.isNationalCode` and
  `'2500'.numberToWords()`, available as `ValersiString`.
- `gmail` for Gmail-only checks. `email` now accepts any well-formed address.
- New names `bankCard`, `legalId`, `mobile`, `uuidV4`, `formatCardNumber` and
  `bankName`. The old names still work but are deprecated. `bankName` returns
  `null` instead of the `Unknown Bank` and `Invalid` strings.
- Numbers written with Persian or Arabic-Indic digits are accepted by
  `nationalCode`, `legalId`, `bankCard`, `iban`, `postCode`, `mobile`,
  `bankName`, `formatCardNumber` and the new date and word methods.
- GitHub Actions run formatting, analysis and the tests on the VM and in Chrome.
  Pushing a version tag publishes to pub.dev.
- A Persian README (`README.fa.md`) and a new banner.

Fixed:

- `nationalCode` rejects codes made of one repeated digit.
- `iban` accepts the `IR` prefix, spaces and dashes, and no longer needs BigInt.
- `postCode` checks the Iran Post format rules. The unused strict mode and its
  range table are gone.
- `uuid` checks hyphen positions and accepts versions 6 to 8 and the nil and
  max UUIDs.
- `mobile` accepts `+98`, `0098`, `98` and no prefix, ignores spaces and
  dashes, and rejects prefixes that no operator uses.
- `formatMoney` keeps the decimal part, keeps a leading minus sign, strips
  leading zeros, never mixes digit styles and understands Arabic-Indic digits.
  It no longer merges decimals into the whole part.
- `isSafe` rejects each of `( ) [ ]` on its own, plus `{ } ; \ ` & --`. A single
  `-` and `@` are allowed now.
- `toEnglishNumbers` converts Arabic-Indic digits too.
- `bankName` fixes the Sheba codes 060, 062, 065 and 075, the card prefix
  505785 and a stray trailing space in `صادرات`, uses one name per bank and
  knows many more card prefixes.
- The README listed `IBAN`, `UUID` and `UUIDv4` instead of the real method
  names.
- Shorter pub.dev topics list and a `lints` setup.

## 1.0.0

- First release.
