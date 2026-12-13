import 'package:test/test.dart';
import 'package:valersi/valersi.dart';

void main() {
  group('Valersi.email', () {
    test('accepts well-formed addresses from any provider', () {
      expect(Valersi.email('input@gmail.com'), isTrue);
      expect(Valersi.email('ghaderi.dev404@gmail.com'), isTrue);
      expect(Valersi.email('user@yahoo.com'), isTrue);
      expect(Valersi.email('first.last@mail.example.co.ir'), isTrue);
      expect(Valersi.email('user+shop@example.org'), isTrue);
      expect(Valersi.email("o'brien_99@example.com"), isTrue);
      expect(Valersi.email('input@temp.mail'), isTrue);
      expect(Valersi.email('  Mixed.Case@EXAMPLE.com '), isTrue);
    });

    test('rejects malformed addresses', () {
      expect(Valersi.email(''), isFalse);
      expect(Valersi.email('plain'), isFalse);
      expect(Valersi.email('@example.com'), isFalse);
      expect(Valersi.email('user@'), isFalse);
      expect(Valersi.email('user@example'), isFalse);
      expect(Valersi.email('user@.com'), isFalse);
      expect(Valersi.email('user@example..com'), isFalse);
      expect(Valersi.email('user@-example.com'), isFalse);
      expect(Valersi.email('user@example.c'), isFalse);
      expect(Valersi.email('a@b.c@gmail.com'), isFalse);
      expect(Valersi.email('a..b@example.com'), isFalse);
      expect(Valersi.email('.ab@example.com'), isFalse);
      expect(Valersi.email('ab.@example.com'), isFalse);
      expect(Valersi.email('inp ut@example.com'), isFalse);
      expect(Valersi.email('user@example.com extra'), isFalse);
      expect(Valersi.email('سلام@example.com'), isFalse);
    });

    test('rejects addresses that are too long', () {
      expect(Valersi.email('${'a' * 64}@example.com'), isTrue);
      expect(Valersi.email('${'a' * 65}@example.com'), isFalse);
      expect(Valersi.email('a@${'b' * 250}.com'), isFalse);
    });
  });

  group('Valersi.gmail', () {
    test('accepts Gmail addresses', () {
      expect(Valersi.gmail('input@gmail.com'), isTrue);
      expect(Valersi.gmail('ghaderi.dev404@gmail.com'), isTrue);
      expect(Valersi.gmail('user+shop@gmail.com'), isTrue);
      expect(Valersi.gmail('  Mixed.Case@GMAIL.com '), isTrue);
    });

    test('rejects everything else', () {
      expect(Valersi.gmail(''), isFalse);
      expect(Valersi.gmail('user@yahoo.com'), isFalse);
      expect(Valersi.gmail('00@gmil.com'), isFalse);
      expect(Valersi.gmail('user@googlemail.com'), isFalse);
      expect(Valersi.gmail('inp=ut@gmail.com'), isFalse);
      expect(Valersi.gmail('a@b.c@gmail.com'), isFalse);
      expect(Valersi.gmail('a..b@gmail.com'), isFalse);
      expect(Valersi.gmail('.ab@gmail.com'), isFalse);
      expect(Valersi.gmail('user@gmail.com extra'), isFalse);
    });
  });
}
