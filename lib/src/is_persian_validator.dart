final _persianChar = RegExp(
  r'[\u0600-\u06FF\uFB8A\u067E\u0686\u06AF\u200C\u200D]',
);

bool containsPersian(String input) {
  if (input.isEmpty) return false;
  return _persianChar.hasMatch(input);
}
