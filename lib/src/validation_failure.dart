/// The reason an input was rejected by one of the `check…` methods.
enum ValidationFailure {
  /// The input is empty.
  empty('The value is empty.', 'این فیلد نباید خالی باشد.'),

  /// The input has fewer digits than required.
  tooShort('The value has too few digits.', 'تعداد ارقام کمتر از حد مجاز است.'),

  /// The input has more digits than allowed.
  tooLong(
    'The value has too many digits.',
    'تعداد ارقام بیشتر از حد مجاز است.',
  ),

  /// The input contains characters that are not digits.
  invalidCharacters(
    'The value may only contain digits.',
    'فقط وارد کردن رقم مجاز است.',
  ),

  /// The input is made of one digit repeated.
  repeatedDigits(
    'The digits must not all be the same.',
    'ارقام نباید یکسان باشند.',
  ),

  /// The check digits do not match the rest of the number.
  invalidChecksum('The number is not valid.', 'عدد وارد شده معتبر نیست.'),

  /// The input does not follow the expected format.
  invalidFormat('The format is not valid.', 'قالب وارد شده معتبر نیست.'),

  /// The month of a date is not between 1 and 12.
  invalidMonth('The month is not valid.', 'ماه وارد شده معتبر نیست.'),

  /// The day of a date does not exist in that month.
  invalidDay('The day is not valid.', 'روز وارد شده معتبر نیست.');

  const ValidationFailure(this.message, this.persianMessage);

  /// A short English description, suitable for logs or English forms.
  final String message;

  /// A short Persian description, suitable for form error texts.
  final String persianMessage;
}
