import 'package:test/test.dart';
import 'package:valersi/valersi.dart';

void main() {
  group('Valersi.isSafe', () {
    test('rejects strings with forbidden characters', () {
      expect(Valersi.isSafe('hello#world'), isFalse);
      expect(Valersi.isSafe('price 100 < 200'), isFalse);
      expect(Valersi.isSafe('select * from users'), isFalse);
      expect(Valersi.isSafe('John "Smith" <admin>'), isFalse);
      expect(Valersi.isSafe("O'Reilly"), isFalse);
    });

    test('accepts ordinary text', () {
      expect(Valersi.isSafe(''), isTrue);
      expect(Valersi.isSafe('hello world'), isTrue);
      expect(Valersi.isSafe('user_name'), isTrue);
      expect(Valersi.isSafe('قیمت ۱۰۰۰ تومان'), isTrue);
      expect(Valersi.isSafe('hello.world'), isTrue);
      expect(Valersi.isSafe('hello+world'), isTrue);
      expect(Valersi.isSafe('hello/world'), isTrue);
      expect(Valersi.isSafe('hello-world'), isTrue);
      expect(Valersi.isSafe('1403-05-15'), isTrue);
      expect(Valersi.isSafe('user@example.com'), isTrue);
      expect(Valersi.isSafe('0912-345-6789'), isTrue);
    });

    test('rejects every bracket on its own', () {
      expect(Valersi.isSafe('function()'), isFalse);
      expect(Valersi.isSafe('array[]'), isFalse);
      expect(Valersi.isSafe('test () comment'), isFalse);
      expect(Valersi.isSafe('foo(x)'), isFalse);
      expect(Valersi.isSafe('a[0]'), isFalse);
      expect(Valersi.isSafe('('), isFalse);
      expect(Valersi.isSafe(')'), isFalse);
      expect(Valersi.isSafe('['), isFalse);
      expect(Valersi.isSafe(']'), isFalse);
    });

    test('rejects injection helpers', () {
      expect(Valersi.isSafe('a;b'), isFalse);
      expect(Valersi.isSafe(r'a\b'), isFalse);
      expect(Valersi.isSafe('`id`'), isFalse);
      expect(Valersi.isSafe('a&b'), isFalse);
      expect(Valersi.isSafe('{a}'), isFalse);
      expect(Valersi.isSafe('x --'), isFalse);
      expect(Valersi.isSafe("x'); DROP TABLE users; --"), isFalse);
    });

    test('ignores letters', () {
      expect(Valersi.isSafe('HELLO WORLD'), isTrue);
      expect(Valersi.isSafe('Hello WORLD'), isTrue);
    });

    test('finds a forbidden character in a long string', () {
      final safe = 'a' * 500;
      expect(Valersi.isSafe(safe), isTrue);
      expect(Valersi.isSafe('$safe;'), isFalse);
    });

    test('rejects input made only of forbidden characters', () {
      expect(Valersi.isSafe('@"#'), isFalse);
      expect(Valersi.isSafe("'<>()[]"), isFalse);
    });
  });
}
