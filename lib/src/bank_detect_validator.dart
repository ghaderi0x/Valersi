import 'to_english_numbers_validator.dart';

const _markazi = 'مرکزی';
const _sanatMadan = 'صنعت و معدن';
const _mellat = 'ملت';
const _refah = 'رفاه';
const _maskan = 'مسکن';
const _sepah = 'سپه';
const _keshavarzi = 'کشاورزی';
const _melli = 'ملی ایران';
const _tejarat = 'تجارت';
const _saderat = 'صادرات';
const _toseeSaderat = 'توسعه صادرات';
const _post = 'پست بانک';
const _toseeTaavon = 'توسعه تعاون';
const _tosee = 'موسسه اعتباری توسعه';
const _ghavamin = 'قوامین';
const _karafarin = 'کارآفرین';
const _parsian = 'پارسیان';
const _eghtesadNovin = 'اقتصاد نوین';
const _saman = 'سامان';
const _pasargad = 'پاسارگاد';
const _sarmayeh = 'سرمایه';
const _sina = 'سینا';
const _mehrIran = 'مهر ایران';
const _shahr = 'شهر';
const _ayandeh = 'آینده';
const _ansar = 'انصار';
const _gardeshgari = 'گردشگری';
const _hekmat = 'حکمت ایرانیان';
const _day = 'دی';
const _iranZamin = 'ایران زمین';
const _resalat = 'رسالت';
const _kosar = 'کوثر';
const _melal = 'ملل';
const _khavarmiane = 'خاورمیانه';
const _mehrEghtesad = 'مهر اقتصاد';
const _noor = 'نور';

const _shebaCodes = {
  '010': _markazi,
  '011': _sanatMadan,
  '012': _mellat,
  '013': _refah,
  '014': _maskan,
  '015': _sepah,
  '016': _keshavarzi,
  '017': _melli,
  '018': _tejarat,
  '019': _saderat,
  '020': _toseeSaderat,
  '021': _post,
  '022': _toseeTaavon,
  '051': _tosee,
  '052': _ghavamin,
  '053': _karafarin,
  '054': _parsian,
  '055': _eghtesadNovin,
  '056': _saman,
  '057': _pasargad,
  '058': _sarmayeh,
  '059': _sina,
  '060': _mehrIran,
  '061': _shahr,
  '062': _ayandeh,
  '063': _ansar,
  '064': _gardeshgari,
  '065': _hekmat,
  '066': _day,
  '069': _iranZamin,
  '070': _resalat,
  '073': _kosar,
  '075': _melal,
  '078': _khavarmiane,
  '079': _mehrEghtesad,
  '080': _noor,
};

const _cardBins = {
  '636795': _markazi,
  '636797': _markazi,
  '627961': _sanatMadan,
  '610433': _mellat,
  '991975': _mellat,
  '589463': _refah,
  '628023': _maskan,
  '589210': _sepah,
  '603770': _keshavarzi,
  '639217': _keshavarzi,
  '603799': _melli,
  '170019': _melli,
  '627353': _tejarat,
  '585983': _tejarat,
  '603769': _saderat,
  '903769': _saderat,
  '627648': _toseeSaderat,
  '207177': _toseeSaderat,
  '627760': _post,
  '502908': _toseeTaavon,
  '628157': _tosee,
  '639599': _ghavamin,
  '627488': _karafarin,
  '502910': _karafarin,
  '622106': _parsian,
  '627884': _parsian,
  '639194': _parsian,
  '627412': _eghtesadNovin,
  '621986': _saman,
  '502229': _pasargad,
  '639347': _pasargad,
  '639607': _sarmayeh,
  '639346': _sina,
  '606373': _mehrIran,
  '502806': _shahr,
  '504706': _shahr,
  '636214': _ayandeh,
  '627381': _ansar,
  '505416': _gardeshgari,
  '505426': _gardeshgari,
  '636949': _hekmat,
  '502938': _day,
  '505785': _iranZamin,
  '504172': _resalat,
  '505801': _kosar,
  '606256': _melal,
  '585947': _khavarmiane,
  '639370': _mehrEghtesad,
  '507677': _noor,
};

String _digitsOf(String input) {
  return toEnglishDigits(input).replaceAll(RegExp(r'[^0-9]'), '');
}

String? findBank(String input) {
  final digits = _digitsOf(input);

  switch (digits.length) {
    case 24:
      return _shebaCodes[digits.substring(2, 5)];
    case 16:
      return _cardBins[digits.substring(0, 6)];
    default:
      return null;
  }
}

String detectBank(String input) {
  final length = _digitsOf(input).length;
  if (length != 16 && length != 24) return 'Invalid';
  return findBank(input) ?? 'Unknown Bank';
}
