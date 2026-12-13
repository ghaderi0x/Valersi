import 'package:test/test.dart';
import 'package:valersi/valersi.dart';

void main() {
  group('Valersi.uuid', () {
    test('rejects empty and wrongly sized input', () {
      expect(Valersi.uuid(''), isFalse);
      expect(Valersi.uuid('123e4567-e89b-12d3-a456-42661417400'), isFalse);
      expect(Valersi.uuid('123e4567e89b12d3a4564266141740000'), isFalse);
      expect(Valersi.uuid('123e4567-e89b-12d3-a456-4266141740000'), isFalse);
    });

    test('accepts the hyphenated form', () {
      expect(Valersi.uuid('123e4567-e89b-12d3-a456-426614174000'), isTrue);
      expect(Valersi.uuid('550e8400-e29b-41d4-a716-446655440000'), isTrue);
      expect(Valersi.uuid('6ba7b810-9dad-11d1-80b4-00c04fd430c8'), isTrue);
    });

    test('accepts the compact form', () {
      expect(Valersi.uuid('123e4567e89b12d3a456426614174000'), isTrue);
      expect(Valersi.uuid('550e8400e29b41d4a716446655440000'), isTrue);
    });

    test('accepts versions 1 to 8', () {
      for (var v = 1; v <= 8; v++) {
        expect(Valersi.uuid('018f3c5e-7a2b-${v}c3d-8e4f-123456789abc'), isTrue);
      }
    });

    test('accepts the nil and max UUIDs', () {
      expect(Valersi.uuid('00000000-0000-0000-0000-000000000000'), isTrue);
      expect(Valersi.uuid('ffffffff-ffff-ffff-ffff-ffffffffffff'), isTrue);
    });

    test('rejects other version digits', () {
      expect(Valersi.uuid('123e4567-e89b-02d3-a456-426614174000'), isFalse);
      expect(Valersi.uuid('123e4567-e89b-92d3-a456-426614174000'), isFalse);
      expect(Valersi.uuid('123e4567-e89b-f2d3-a456-426614174000'), isFalse);
    });

    test('rejects other variant digits', () {
      expect(Valersi.uuid('123e4567-e89b-12d3-7566-426614174000'), isFalse);
      expect(Valersi.uuid('123e4567-e89b-12d3-c566-426614174000'), isFalse);
      expect(Valersi.uuid('123e4567-e89b-12d3-f566-426614174000'), isFalse);
    });

    test('accepts the 8, 9, a and b variants', () {
      expect(Valersi.uuid('123e4567-e89b-12d3-8566-426614174000'), isTrue);
      expect(Valersi.uuid('123e4567-e89b-12d3-9566-426614174000'), isTrue);
      expect(Valersi.uuid('123e4567-e89b-12d3-a566-426614174000'), isTrue);
      expect(Valersi.uuid('123e4567-e89b-12d3-b566-426614174000'), isTrue);
    });

    test('ignores case', () {
      expect(Valersi.uuid('123E4567-E89B-12D3-A456-426614174000'), isTrue);
      expect(Valersi.uuid('550e8400E29b41d4A716446655440000'), isTrue);
    });

    test('rejects non-hex characters', () {
      expect(Valersi.uuid('123e4567-e89b-12d3-a456-42661417400g'), isFalse);
      expect(Valersi.uuid('123e4567-e89b-12d3-a456-426614174zz0'), isFalse);
    });

    test('rejects hyphens in the wrong places', () {
      expect(Valersi.uuid('123e4567e89b-12d3-a456-426614174000'), isFalse);
      expect(Valersi.uuid('123e4567-e89b12d3-a456-426614174000'), isFalse);
      expect(Valersi.uuid('123e4567e-89b-12d3-a456-426614174000'), isFalse);
      expect(Valersi.uuid('123e4567-e89b-12d3-a456-4266141740-0'), isFalse);
      expect(Valersi.uuid('123e4567-e89b-12d3-a45-6426614174000'), isFalse);
      expect(Valersi.uuid('123e4567_e89b_12d3_a456_426614174000'), isFalse);
    });
  });

  group('Valersi.uuidV4', () {
    test('rejects invalid input', () {
      expect(Valersi.uuidV4(''), isFalse);
      expect(Valersi.uuidV4('not-a-uuid'), isFalse);
      expect(Valersi.uuidV4('123e4567e-89b-42d3-a456-426614174000'), isFalse);
    });

    test('accepts version 4', () {
      expect(Valersi.uuidV4('123e4567-e89b-4fd3-a456-426614174000'), isTrue);
      expect(Valersi.uuidV4('550e8400-e29b-41d4-a716-446655440000'), isTrue);
      expect(Valersi.uuidV4('6ba7b810-9dad-41d1-80b4-00c04fd430c8'), isTrue);
      expect(Valersi.uuidV4('123e4567e89b4fd3a456426614174000'), isTrue);
    });

    test('rejects every other version', () {
      expect(Valersi.uuidV4('123e4567-e89b-12d3-a456-426614174000'), isFalse);
      expect(Valersi.uuidV4('123e4567-e89b-32d3-a456-426614174000'), isFalse);
      expect(Valersi.uuidV4('123e4567-e89b-52d3-a456-426614174000'), isFalse);
      expect(Valersi.uuidV4('123e4567-e89b-72d3-a456-426614174000'), isFalse);
      expect(Valersi.uuidV4('123e4567e89b12d3a456426614174000'), isFalse);
      expect(Valersi.uuidV4('00000000-0000-0000-0000-000000000000'), isFalse);
    });
  });
}
