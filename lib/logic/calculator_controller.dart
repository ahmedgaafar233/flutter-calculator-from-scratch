import 'package:flutter/foundation.dart';

import 'calculator.dart';

/// Connects the keypad to the Calculator and tells the screen when to redraw.
class CalculatorController extends ChangeNotifier {
  final Calculator _calculator = Calculator();

  String get display => _calculator.display;
  String get expression => _calculator.expression;

  void press(String key) {
    switch (key) {
      case 'AC':
        _calculator.pressClear();
      case '±':
        _calculator.pressToggleSign();
      case '%':
        _calculator.pressPercent();
      case '⌫':
        _calculator.pressBackspace();
      case '+' || '−' || '×' || '÷':
        _calculator.pressOperator(key);
      case '=':
        _calculator.pressEquals();
      case '.':
        _calculator.pressDot();
      default:
        _calculator.pressDigit(key);
    }
    notifyListeners();
  }
}
