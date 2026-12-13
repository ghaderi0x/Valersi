String toEnglishDigits(String text) {
  return text.replaceAllMapped(RegExp(r'[\u06F0-\u06F9\u0660-\u0669]'), (m) {
    final unit = m[0]!.codeUnitAt(0);
    final base = unit >= 0x06F0 ? 0x06F0 : 0x0660;
    return String.fromCharCode(unit - base + 0x30);
  });
}
