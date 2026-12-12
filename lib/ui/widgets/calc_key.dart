import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/design_tokens.dart';

enum KeyKind { digit, function, operator, equals }

/// One reusable calculator key. Its look depends only on its [kind].
class CalcKey extends StatefulWidget {
  const CalcKey({
    super.key,
    required this.label,
    required this.kind,
    required this.onPressed,
  });

  final String label;
  final KeyKind kind;
  final VoidCallback onPressed;

  @override
  State<CalcKey> createState() => _CalcKeyState();
}

class _CalcKeyState extends State<CalcKey> {
  bool _pressed = false;

  void _setPressed(bool value) => setState(() => _pressed = value);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _setPressed(true),
      onTapUp: (_) => _setPressed(false),
      onTapCancel: () => _setPressed(false),
      onTap: () {
        HapticFeedback.lightImpact();
        widget.onPressed();
      },
      child: AnimatedScale(
        scale: _pressed ? 0.93 : 1,
        duration: const Duration(milliseconds: 90),
        child: Container(
          alignment: Alignment.center,
          decoration: _decorationFor(widget.kind, pressed: _pressed),
          child: Text(
            widget.label,
            style: AppText.key.copyWith(color: _textColorFor(widget.kind)),
          ),
        ),
      ),
    );
  }

  static Color _textColorFor(KeyKind kind) => switch (kind) {
    KeyKind.digit => AppColors.textPrimary,
    KeyKind.function => AppColors.cyan,
    KeyKind.operator => AppColors.violetLight,
    KeyKind.equals => AppColors.background,
  };

  static BoxDecoration _decorationFor(KeyKind kind, {required bool pressed}) {
    final shape = BorderRadius.circular(AppRadius.key);
    return switch (kind) {
      KeyKind.equals => BoxDecoration(
        borderRadius: shape,
        gradient: const LinearGradient(
          colors: [AppColors.cyan, AppColors.violet],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.cyan.withValues(alpha: pressed ? 0.7 : 0.35),
            blurRadius: pressed ? 28 : 18,
          ),
        ],
      ),
      KeyKind.operator => BoxDecoration(
        borderRadius: shape,
        color: AppColors.violet.withValues(alpha: pressed ? 0.35 : 0.2),
        border: Border.all(color: AppColors.violet.withValues(alpha: 0.7)),
      ),
      KeyKind.function => BoxDecoration(
        borderRadius: shape,
        color: AppColors.glassFillStrong,
        border: Border.all(color: AppColors.glassBorder),
      ),
      KeyKind.digit => BoxDecoration(
        borderRadius: shape,
        color: pressed ? AppColors.glassFillStrong : AppColors.glassFill,
        border: Border.all(color: AppColors.glassBorder),
      ),
    };
  }
}
