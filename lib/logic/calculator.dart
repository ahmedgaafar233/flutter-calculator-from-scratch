/// The brain of the calculator. Plain Dart, no Flutter, so it is easy to test.
class Calculator {
  String display = '0'; // the number on the big screen
  String expression = ''; // the small line above it, like "12 +"
  double? _stored; // the number the calculator remembers
  String? _operator; // the operation waiting: + − × ÷
  bool _startNew = false; // is the next digit the start of a new number?

  void pressDigit(String digit) {
    if (display == 'Error') display = '0';
    if (_startNew && _operator == null) expression = '';
    if (_startNew || display == '0') {
      display = digit;
      _startNew = false;
    } else {
      display += digit;
    }
  }

  void pressDot() {
    if (display == 'Error') display = '0';
    if (_startNew) {
      display = '0.';
      _startNew = false;
    } else if (!display.contains('.')) {
      display += '.';
    }
  }

  void pressOperator(String operator) {
    if (display == 'Error') return;
    _calculatePending();
    if (display == 'Error') return;
    _stored = double.parse(display);
    _operator = operator;
    expression = '$display $operator';
    _startNew = true;
  }

  void pressEquals() {
    if (display == 'Error') return;
    if (_operator != null) expression = '$expression $display =';
    _calculatePending();
    _stored = null;
    _operator = null;
    _startNew = true;
  }

  void pressClear() {
    display = '0';
    expression = '';
    _stored = null;
    _operator = null;
    _startNew = false;
  }

  void pressToggleSign() {
    if (display == 'Error' || display == '0') return;
    display = display.startsWith('-') ? display.substring(1) : '-$display';
  }

  void pressPercent() {
    if (display == 'Error') return;
    display = _format(double.parse(display) / 100);
  }

  void pressBackspace() {
    if (display == 'Error' || _startNew) return;
    display = display.length > 1
        ? display.substring(0, display.length - 1)
        : '0';
    if (display == '-') display = '0';
  }

  void _calculatePending() {
    final a = _stored;
    final operator = _operator;
    if (a == null || operator == null) return;
    final b = double.parse(display);
    final result = switch (operator) {
      '+' => a + b,
      '−' => a - b,
      '×' => a * b,
      '÷' => b == 0 ? double.nan : a / b,
      _ => b,
    };
    display = result.isNaN || result.isInfinite ? 'Error' : _format(result);
  }

  /// 0.1 + 0.2 is 0.30000000000000004 in a computer: we round it for humans.
  String _format(double value) {
    var text = value.toStringAsFixed(10);
    if (text.contains('.')) {
      text = text
          .replaceFirst(RegExp(r'0+$'), '')
          .replaceFirst(RegExp(r'\.$'), '');
    }
    return text;
  }
}
