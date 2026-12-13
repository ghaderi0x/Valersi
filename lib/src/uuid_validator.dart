import 'validation_failure.dart';

final _hex32 = RegExp(r'^[0-9a-f]{32}$');

String? _compact(String input) {
  if (input.length == 32) return input.toLowerCase();
  if (input.length != 36) return null;

  for (final i in const [8, 13, 18, 23]) {
    if (input[i] != '-') return null;
  }
  return input.replaceAll('-', '').toLowerCase();
}

ValidationFailure? checkUuid(String input) {
  if (input.isEmpty) return ValidationFailure.empty;

  final hex = _compact(input);
  if (hex == null || !_hex32.hasMatch(hex)) {
    return ValidationFailure.invalidFormat;
  }

  if (hex == '0' * 32 || hex == 'f' * 32) return null;

  final knownVersion = '12345678'.contains(hex[12]);
  final knownVariant = '89ab'.contains(hex[16]);
  return knownVersion && knownVariant ? null : ValidationFailure.invalidFormat;
}

bool isValidUuid(String input) => checkUuid(input) == null;

bool isValidUuidV4(String input) {
  if (!isValidUuid(input)) return false;
  return _compact(input)![12] == '4';
}
