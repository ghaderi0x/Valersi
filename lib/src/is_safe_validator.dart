const _forbidden = [
  '#',
  r'$',
  '%',
  '(',
  ')',
  '[',
  ']',
  '{',
  '}',
  '*',
  '|',
  '"',
  "'",
  '<',
  '>',
  ';',
  r'\',
  '`',
  '&',
  '--',
];

bool isSafeInput(String input) => !_forbidden.any(input.contains);
