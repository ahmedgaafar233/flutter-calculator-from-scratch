import 'package:flutter/material.dart';
import 'package:flutter_calculator/main.dart' as app;
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

Future<void> shot(WidgetTester tester, String name) async {
  await tester.pump();
  debugPrint('SHOT:$name');
  await Future<void>.delayed(const Duration(milliseconds: 2500));
}

Future<void> keys(WidgetTester tester, List<String> labels) async {
  for (final label in labels) {
    await tester.tap(find.byKey(Key('key_$label')));
    await tester.pump(const Duration(milliseconds: 250));
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('calculator demo', (tester) async {
    app.main();
    // The background animates forever, so pumpAndSettle would wait forever.
    await tester.pump(const Duration(seconds: 1));
    await shot(tester, '01_start');

    await keys(tester, ['1', '2', '+', '3']);
    await shot(tester, '02_typing');
    await keys(tester, ['=']);
    await shot(tester, '03_result');

    await keys(tester, ['AC', '7', '×', '8', '=']);
    await shot(tester, '04_seven_times_eight');

    await keys(tester, ['AC', '5', '÷', '0', '=']);
    await shot(tester, '05_error');

    expect(tester.widget<Text>(find.byKey(const Key('display'))).data, 'Error');
  });
}
