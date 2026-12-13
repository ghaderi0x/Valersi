<p align="center">
  <img src="assets/banner.png" alt="Valersi: اعتبارسنجی داده‌های ایرانی" width="100%">
</p>

<p align="center">
  <a href="https://pub.dev/packages/valersi"><img src="https://img.shields.io/pub/v/valersi.svg" alt="pub package"></a>
  <a href="https://pub.dev/packages/valersi/score"><img src="https://img.shields.io/pub/points/valersi" alt="pub points"></a>
  <a href="https://github.com/ghaderi0x/Valersi/actions/workflows/ci.yml"><img src="https://github.com/ghaderi0x/Valersi/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License: MIT"></a>
</p>

<p align="center"><a href="README.md">English</a></p>

<div dir="rtl">

ولرسی (Valersi) مجموعه‌ای از اعتبارسنج‌ها و ابزارهای قالب‌بندی برای داده‌هایی است
که اپلیکیشن‌های ایرانی هر روز با آن‌ها سروکار دارند. کد آن فقط Dart است، به هیچ
پکیج دیگری وابسته نیست و در Dart، فلاتر و وب یکسان کار می‌کند.

- **اعتبارسنجی** کد ملی، شناسه ملی حقوقی، کارت بانکی، شبا، کد پستی، شماره موبایل،
  ایمیل، UUID و تاریخ شمسی
- **دلیل رد شدن مقدار** همراه با پیام‌های آماده فارسی و انگلیسی برای فیلدهای فرم
- **تمیز کردن متن و ارقام فارسی**، قالب‌بندی مبلغ و شماره کارت، نوشتن عدد به
  حروف و خواندن دوباره آن
- **استفاده به هر شکلی که دوست دارید**، از کلاس `Valersi` یا مستقیم روی `String`

## نصب

</div>

```bash
dart pub add valersi
```

<div dir="rtl">

یا در پروژه فلاتر:

</div>

```bash
flutter pub add valersi
```

<div dir="rtl">

## شروع سریع

</div>

```dart
import 'package:valersi/valersi.dart';

void main() {
  print(Valersi.nationalCode('1653976772'));
  print(Valersi.bankName('6037991199500590'));
  print(Valersi.numberToWords('2500'));
  print('1403/12/30'.isJalaliDate);
}
```

<div dir="rtl">

نمونه کامل‌تر در [example/main.dart](example/main.dart) است.

## اعتبارسنج‌ها

</div>

| متد | بررسی | نمونه | نتیجه |
|-----|-------|-------|-------|
| `nationalCode` | کد ملی ۱۰ رقمی | `Valersi.nationalCode('1653976772')` | `true` |
| `legalId` | شناسه ملی حقوقی ۱۱ رقمی | `Valersi.legalId('14002022404')` | `true` |
| `bankCard` | شماره کارت ۱۶ رقمی (الگوریتم Luhn) | `Valersi.bankCard('6037991199500590')` | `true` |
| `iban` | شماره شبا، با `IR` یا بدون آن | `Valersi.iban('IR930150000001351800087201')` | `true` |
| `postCode` | کد پستی ۱۰ رقمی | `Valersi.postCode('7133134567')` | `true` |
| `mobile` | شماره موبایل با هر قالب رایج | `Valersi.mobile('+989123456789')` | `true` |
| `email` | آدرس ایمیل با قالب درست | `Valersi.email('test@example.com')` | `true` |
| `gmail` | فقط ایمیل جیمیل | `Valersi.gmail('test@gmail.com')` | `true` |
| `uuid` | UUID نسخه ۱ تا ۸ | `Valersi.uuid('550e8400-e29b-41d4-a716-446655440000')` | `true` |
| `uuidV4` | فقط UUID نسخه ۴ | `Valersi.uuidV4('550e8400-e29b-41d4-a716-446655440000')` | `true` |
| `jalaliDate` | تاریخ شمسی واقعی، با در نظر گرفتن سال کبیسه | `Valersi.jalaliDate('1403/12/30')` | `true` |

<div dir="rtl">

## بفهمید چرا رد شد

برای هر اعتبارسنج بالا که عدد یا تاریخ را بررسی می‌کند، یک متد دوقلو با پیشوند
`check` هست. اگر مقدار درست باشد `null` برمی‌گرداند و اگر نه، یک
`ValidationFailure`.

</div>

```dart
Valersi.checkNationalCode('1653976772');
Valersi.checkNationalCode('1111111111');
Valersi.checkNationalCode('165397677');
Valersi.checkNationalCode('1653976773');
```

<div dir="rtl">

این چهار فراخوانی به ترتیب `null`، `ValidationFailure.repeatedDigits`،
`ValidationFailure.tooShort` و `ValidationFailure.invalidChecksum` برمی‌گردانند.

هر خطا یک `message` انگلیسی و یک `persianMessage` فارسی دارد. برای فیلد فرم در
فلاتر همین یک خط کافی است:

</div>

```dart
TextFormField(
  validator: (value) => Valersi.checkNationalCode(value ?? '')?.persianMessage,
)
```

| خطا | معنی |
|-----|------|
| `empty` | چیزی وارد نشده |
| `tooShort`، `tooLong` | تعداد ارقام درست نیست |
| `invalidCharacters` | چیزی غیر از رقم وارد شده |
| `repeatedDigits` | یک رقم تکرار شده، مثل `1111111111` |
| `invalidChecksum` | رقم کنترل با بقیه عدد نمی‌خواند |
| `invalidFormat` | قالب درست نیست (موبایل، ایمیل، UUID، کد پستی، تاریخ) |
| `invalidMonth`، `invalidDay` | چنین تاریخی وجود ندارد |

<div dir="rtl">

این متدها موجودند: `checkNationalCode`، `checkLegalId`، `checkBankCard`،
`checkIban`، `checkPostCode`، `checkMobile`، `checkEmail`، `checkGmail`،
`checkUuid` و `checkJalaliDate`.

## متن و عدد فارسی

</div>

| متد | کار | نمونه | نتیجه |
|-----|-----|-------|-------|
| `normalizePersian` | درست کردن حروف عربی، ارقام، فاصله‌ها و نیم‌فاصله | `Valersi.normalizePersian('كتاب يك')` | `کتاب یک` |
| `toPersianNumbers` | ارقام لاتین به فارسی | `Valersi.toPersianNumbers('123456')` | `۱۲۳۴۵۶` |
| `toEnglishNumbers` | ارقام فارسی و عربی به لاتین | `Valersi.toEnglishNumbers('۱۲۳۴۵۶')` | `123456` |
| `formatMoney` | جداکننده هزارگان | `Valersi.formatMoney('12500000')` | `12,500,000` |
| `formatCardNumber` | چهارتا‌چهارتا کردن شماره کارت | `Valersi.formatCardNumber('6037991199500590')` | `6037 9911 9950 0590` |
| `numberToWords` | عدد به حروف فارسی | `Valersi.numberToWords('2500')` | `دو هزار و پانصد` |
| `wordsToNumber` | حروف فارسی به عدد | `Valersi.wordsToNumber('دو میلیون و سیصد هزار')` | `2300000` |
| `bankName` | نام بانک از روی کارت یا شبا | `Valersi.bankName('6037991199500590')` | `ملی ایران` |

<div dir="rtl">

`numberToWords` تا ۱۵ رقم صحیح، عدد منفی و اعشار را پشتیبانی می‌کند
(`Valersi.numberToWords('2.5')` می‌شود `دو و پنج دهم`). `wordsToNumber` همان‌طور که
مبلغ‌های بزرگ را به زبان می‌آوریم هم می‌خواند، مثل `هزار میلیارد`.

`normalizePersian` حروف عربی `ي`، `ى` و `ك` را به `ی` و `ک` تبدیل می‌کند، ارقام
عربی را به فارسی برمی‌گرداند، اعراب و کشیده را حذف می‌کند، فاصله‌های عجیب را
معمولی می‌کند، نیم‌فاصله‌ها را مرتب می‌کند و فاصله‌های تکراری را یکی می‌کند.

## مستقیم روی String

با `import 'package:valersi/valersi.dart';` همه این بررسی‌ها روی هر رشته‌ای در
دسترس است:

</div>

```dart
'1653976772'.isNationalCode;
'09123456789'.isMobile;
'1403/05/12'.isJalaliDate;
'۱۲۳۴۵۶۷'.formatMoney();
'كتاب'.normalizePersian();
'2500'.numberToWords();
```

<div dir="rtl">

گتری‌ها: `isNationalCode`، `isLegalId`، `isBankCard`، `isSheba`، `isPostCode`،
`isMobile`، `isEmail`، `isGmail`، `isUuid`، `isUuidV4`، `isJalaliDate`، `isSafe` و
`bankName`. متدها: `toPersianNumbers()`، `toEnglishNumbers()`، `formatMoney()`،
`formatCardNumber()`، `normalizePersian()`، `numberToWords()` و `wordsToNumber()`.

اگر پکیج دیگری همین نام‌ها را روی `String` تعریف کرده، ولرسی را با
`hide ValersiString` ایمپورت کنید و از کلاس `Valersi` استفاده کنید.

## نکته‌ها

- اعتبارسنج‌های مبتنی بر رقم کنترل فقط نشان می‌دهند عدد از نظر ساختار درست است.
  نمی‌توانند بگویند این عدد واقعاً متعلق به یک شخص، شرکت یا حساب است.
- هر متدی که عدد می‌گیرد ارقام فارسی و عربی را هم می‌پذیرد، پس
  `Valersi.nationalCode('۱۶۵۳۹۷۶۷۷۲')` کار می‌کند.
- `nationalCode` کدهایی را که از تکرار یک رقم ساخته شده‌اند رد می‌کند، حتی اگر
  رقم کنترلشان درست درآمده باشد.
- `postCode` قواعد قالب پست ایران را دنبال می‌کند: در چهار رقم اول `0` و `2` نباشد،
  رقم پنجم `0`، `2` یا `5` نباشد، بعد از آن هیچ `2` نباشد و چهار رقم اول یکسان نباشند.
- `mobile` این شکل‌ها را می‌پذیرد: `09123456789`، `9123456789`، `989123456789`،
  `+989123456789` و `00989123456789`، با فاصله یا خط تیره اختیاری. فقط پیش‌شماره‌هایی
  که اپراتورهای ایرانی استفاده می‌کنند قبول است.
- `jalaliDate` برای سال کبیسه از قاعده ۳۳ ساله استفاده می‌کند که برای سال‌های
  امروزی با تقویم رسمی یکی است.
- `email` یک بررسی کاربردی قالب است و تحلیلگر کامل RFC 5322 نیست.
- `bankName` وقتی بانک ناشناس باشد یا ورودی نه ۱۶ رقم باشد و نه ۲۴ رقم، `null`
  برمی‌گرداند. فهرست بانک‌ها در طول زمان تغییر می‌کند و ممکن است کارت‌های کمیاب به
  نسخه جدیدتر نیاز داشته باشند.
- `formatMoney` علامت منفی ابتدای عدد و بخش اعشاری را نگه می‌دارد و اگر ورودی رقم
  فارسی داشت خروجی هم فارسی است.
- `isEnglish` وقتی متن یک حرف لاتین، رقم یا خط تیره داشته باشد `true` است و
  `isPersian` وقتی حتی یک نویسه فارسی یا عربی داشته باشد. هر دو دنبال حداقل یک
  تطابق می‌گردند، نه کل متن.
- `isSafe` یک فیلتر سریع است و ابزار امنیتی نیست. برای کار جدی از کوئری پارامتری و
  escape مناسب استفاده کنید.
- همه چیز روی وب هم کار می‌کند. تست‌ها هم روی VM و هم در Chrome اجرا می‌شوند.

## متدهای تغییرنام‌یافته

این نام‌ها هنوز کار می‌کنند اما منسوخ شده‌اند و در یک نسخه اصلی بعدی حذف می‌شوند.

</div>

| نام قدیمی | نام جدید |
|-----------|----------|
| `bankCardNO` | `bankCard` |
| `legalNationID` | `legalId` |
| `mobileNO` | `mobile` |
| `uuidv4` | `uuidV4` |
| `formatCardNo` | `formatCardNumber` |
| `bankDetect` | `bankName` (به جای `Unknown Bank` یا `Invalid` مقدار `null` برمی‌گرداند) |

<div dir="rtl">

## مشارکت

issue و pull request خوش‌آمد است. پیش از ارسال این دستورها را اجرا کنید:

</div>

```bash
dart format .
dart analyze
dart test
dart test -p chrome
```

<div dir="rtl">

## مجوز

MIT. فایل [LICENSE](LICENSE) را ببینید.

ساخته‌شده توسط امیرمحمد قادری، ghaderi.dev404@gmail.com

</div>
