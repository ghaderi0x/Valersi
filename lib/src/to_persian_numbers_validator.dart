String toPersianDigits(String text) {
  return text.replaceAllMapped(
    RegExp(r'[0-9]'),
    (m) => String.fromCharCode(m[0]!.codeUnitAt(0) - 0x30 + 0x06F0),
  );
}
