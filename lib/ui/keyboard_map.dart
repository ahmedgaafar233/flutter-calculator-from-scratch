import 'package:flutter/services.dart';

/// On a computer, the real keyboard works too. Returns the key label, or null.
String? labelForKeyEvent(KeyEvent event) {
  if (event is! KeyDownEvent) return null;
  if (event.logicalKey == LogicalKeyboardKey.enter) return '=';
  if (event.logicalKey == LogicalKeyboardKey.backspace) return '⌫';
  if (event.logicalKey == LogicalKeyboardKey.escape) return 'AC';
  return switch (event.character) {
    final c? when '0123456789.%'.contains(c) => c,
    '+' => '+',
    '-' => '−',
    '*' => '×',
    '/' => '÷',
    '=' => '=',
    _ => null,
  };
}
