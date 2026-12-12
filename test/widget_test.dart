import 'package:flutter/material.dart';
import 'package:flutter_calculator/main.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> tapKeys(WidgetTester tester, List<String> labels) async {
  for (final label in labels) {
    await tester.tap(find.byKey(Key('key_$label')));
    await tester.pump();
  }
}

String shown(WidgetTester tester, String key) =>
    tester.widget<Text>(find.byKey(Key(key))).data!;

void main() {
  testWidgets('tapping 7 + 8 = shows 15', (tester) async {
    await tester.pumpWidget(const CalculatorApp());
    await tapKeys(tester, ['7', '+', '8', '=']);
    expect(shown(tester, 'display'), '15');
    expect(shown(tester, 'expression'), '7 + 8 =');
  });

  testWidgets('AC clears everything', (tester) async {
    await tester.pumpWidget(const CalculatorApp());
    await tapKeys(tester, ['9', '×', '9', 'AC']);
    expect(shown(tester, 'display'), '0');
    expect(shown(tester, 'expression'), '');
  });
}
