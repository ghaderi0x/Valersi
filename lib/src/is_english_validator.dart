final _englishChar = RegExp(r'[a-zA-Z0-9-]');

bool containsEnglish(String input) {
  if (input.isEmpty) return false;
  return _englishChar.hasMatch(input);
}
