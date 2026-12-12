import 'package:flutter/material.dart';

import '../core/design_tokens.dart';
import '../logic/calculator_controller.dart';
import 'keyboard_map.dart';
import 'keypad.dart';
import 'widgets/aurora_background.dart';
import 'widgets/display_panel.dart';
import 'widgets/glass_panel.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final CalculatorController _controller = CalculatorController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    final label = labelForKeyEvent(event);
    if (label == null) return KeyEventResult.ignored;
    _controller.press(label);
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: AuroraBackground(
        child: SafeArea(
          child: Focus(
            autofocus: true,
            onKeyEvent: _onKeyEvent,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.large),
                  child: ListenableBuilder(
                    listenable: _controller,
                    builder: (context, _) => Column(
                      spacing: AppSpacing.large,
                      children: [
                        Expanded(
                          flex: 2,
                          child: DisplayPanel(
                            display: _controller.display,
                            expression: _controller.expression,
                          ),
                        ),
                        Expanded(
                          flex: 5,
                          child: GlassPanel(
                            padding: const EdgeInsets.all(AppSpacing.medium),
                            child: Keypad(onKey: _controller.press),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
