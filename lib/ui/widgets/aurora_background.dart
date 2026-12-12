import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/design_tokens.dart';

/// A slow, moving glow drawn with code only: no image files needed.
class AuroraBackground extends StatefulWidget {
  const AuroraBackground({super.key, required this.child});

  final Widget child;

  @override
  State<AuroraBackground> createState() => _AuroraBackgroundState();
}

class _AuroraBackgroundState extends State<AuroraBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 24),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) =>
          CustomPaint(painter: _AuroraPainter(_controller.value), child: child),
      child: widget.child,
    );
  }
}

class _AuroraPainter extends CustomPainter {
  _AuroraPainter(this.time);

  final double time; // 0..1, loops forever

  static const _blobs = [
    (color: AppColors.cyan, phase: 0.0, radius: 0.55),
    (color: AppColors.violet, phase: 0.33, radius: 0.6),
    (color: AppColors.pink, phase: 0.66, radius: 0.45),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = AppColors.background);
    for (final blob in _blobs) {
      final angle = 2 * math.pi * (time + blob.phase);
      final center = Offset(
        size.width * (0.5 + 0.38 * math.cos(angle)),
        size.height * (0.5 + 0.32 * math.sin(angle * 1.3)),
      );
      final radius = size.longestSide * blob.radius;
      final shader = RadialGradient(
        colors: [
          blob.color.withValues(alpha: 0.42),
          blob.color.withValues(alpha: 0),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
      canvas.drawCircle(center, radius, Paint()..shader = shader);
    }
  }

  @override
  bool shouldRepaint(_AuroraPainter oldDelegate) => oldDelegate.time != time;
}
