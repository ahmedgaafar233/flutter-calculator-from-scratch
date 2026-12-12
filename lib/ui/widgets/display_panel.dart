import 'package:flutter/material.dart';

import '../../core/design_tokens.dart';
import 'glass_panel.dart';

/// The big screen: a small expression line on top, the result below.
class DisplayPanel extends StatelessWidget {
  const DisplayPanel({
    super.key,
    required this.display,
    required this.expression,
  });

  final String display;
  final String expression;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      padding: const EdgeInsets.all(AppSpacing.large),
      child: Align(
        alignment: Alignment.bottomRight,
        // On a small window the whole block shrinks instead of overflowing.
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.bottomRight,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                expression,
                key: const Key('expression'),
                style: AppText.expression,
              ),
              const SizedBox(height: AppSpacing.small),
              Text(display, key: const Key('display'), style: AppText.display),
            ],
          ),
        ),
      ),
    );
  }
}
