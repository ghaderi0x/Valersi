String normalizePersianText(String input) {
  var text = input
      .replaceAll('\u064A', '\u06CC')
      .replaceAll('\u0649', '\u06CC')
      .replaceAll('\u0643', '\u06A9')
      .replaceAll('\u0629', '\u0647')
      .replaceAll(RegExp(r'[\u064B-\u0652\u0670\u0640]'), '')
      .replaceAllMapped(
        RegExp(r'[\u0660-\u0669]'),
        (m) => String.fromCharCode(m[0]!.codeUnitAt(0) - 0x0660 + 0x06F0),
      )
      .replaceAll(RegExp(r'[\u00A0\u2000-\u200A\u202F\u205F\u3000]'), ' ');

  text = text
      .replaceAll(RegExp('\u200C{2,}'), '\u200C')
      .replaceAllMapped(RegExp('\u200C*(\\s)\u200C*'), (m) => m[1]!)
      .replaceAll(RegExp('^\u200C+|\u200C+\$'), '')
      .replaceAll(RegExp(r'[ \t]{2,}'), ' ');

  return text.trim();
}
