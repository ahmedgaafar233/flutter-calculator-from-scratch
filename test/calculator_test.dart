import 'package:flutter_calculator/logic/calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void type(Calculator c, String keys) {
  for (final key in keys.split('')) {
    if ('0123456789'.contains(key)) {
      c.pressDigit(key);
    } else if (key == '.') {
      c.pressDot();
    } else if (key == '=') {
      c.pressEquals();
    } else {
      c.pressOperator(key);
    }
  }
}

void main() {
  test('starts at 0', () {
    expect(Calculator().display, '0');
  });

  test('12 + 3 = 15', () {
    final c = Calculator();
    type(c, '12+3=');
    expect(c.display, '15');
  });

  test('7 × 8 = 56', () {
    final c = Calculator();
    type(c, '7×8=');
    expect(c.display, '56');
  });

  test('operations chain from left to right: 2 + 3 × 4 = 20', () {
    final c = Calculator();
    type(c, '2+3×4=');
    expect(c.display, '20');
  });

  test('decimals: 0.1 + 0.2 = 0.3 (no 0.30000000000000004)', () {
    final c = Calculator();
    type(c, '0.1+0.2=');
    expect(c.display, '0.3');
  });

  test('the small line shows the expression: 12 + 3 =', () {
    final c = Calculator();
    type(c, '12+3');
    expect(c.expression, '12 +');
    type(c, '=');
    expect(c.expression, '12 + 3 =');
    expect(c.display, '15');
  });

  test('division by zero shows Error and AC recovers', () {
    final c = Calculator();
    type(c, '5÷0=');
    expect(c.display, 'Error');
    c.pressClear();
    expect(c.display, '0');
  });

  test('toggle sign, percent and backspace', () {
    final c = Calculator();
    type(c, '50');
    c.pressToggleSign();
    expect(c.display, '-50');
    c.pressPercent();
    expect(c.display, '-0.5');
    c.pressClear();
    type(c, '123');
    c.pressBackspace();
    expect(c.display, '12');
  });
}
