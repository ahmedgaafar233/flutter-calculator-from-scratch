import 'package:flutter/material.dart';

import '../core/design_tokens.dart';
import 'widgets/calc_key.dart';

/// The layout is plain data: change a label here and the keypad changes.
const _layout = <List<(String, KeyKind)>>[
  [
    ('AC', KeyKind.function),
    ('⌫', KeyKind.function),
    ('%', KeyKind.function),
    ('÷', KeyKind.operator),
  ],
  [
    ('7', KeyKind.digit),
    ('8', KeyKind.digit),
    ('9', KeyKind.digit),
    ('×', KeyKind.operator),
  ],
  [
    ('4', KeyKind.digit),
    ('5', KeyKind.digit),
    ('6', KeyKind.digit),
    ('−', KeyKind.operator),
  ],
  [
    ('1', KeyKind.digit),
    ('2', KeyKind.digit),
    ('3', KeyKind.digit),
    ('+', KeyKind.operator),
  ],
  [
    ('±', KeyKind.function),
    ('0', KeyKind.digit),
    ('.', KeyKind.digit),
    ('=', KeyKind.equals),
  ],
];

class Keypad extends StatelessWidget {
  const Keypad({super.key, required this.onKey});

  final ValueChanged<String> onKey;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSpacing.medium,
      children: [
        for (final row in _layout)
          Expanded(
            child: Row(
              spacing: AppSpacing.medium,
              children: [
                for (final (label, kind) in row)
                  Expanded(
                    child: CalcKey(
                      key: Key('key_$label'),
                      label: label,
                      kind: kind,
                      onPressed: () => onKey(label),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
