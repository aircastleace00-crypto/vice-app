import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// The Vice mark: a crossed-outline V in a purple-to-dark gradient (Round 0, 2026-11-27).
/// Borderless, for use inside the app (chat avatar, sidebar, welcome). The tiled version is the app icon.
class ViceLogo extends StatelessWidget {
  const ViceLogo({super.key, this.size = 32, this.animate = true});
  final double size;
  final bool animate; // kept for compatibility with existing callers; the mark is still

  @override
  Widget build(BuildContext context) => SizedBox(width: size, height: size, child: CustomPaint(painter: _VPainter()));
}

class _VPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Geometry from ~/vice-mockups/icon.svg (300 box): two rounded outlines rotated +-26 deg around (100,160).
    final s = size.width / 300.0;
    final shader = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFFF1F1F4), Color(0xFF5A28C0), Color(0xFF2A1F44)],
      stops: [0, .55, 1],
    ).createShader(Offset.zero & size);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 15 * s
      ..shader = shader;
    canvas.save();
    canvas.translate(size.width * .14, size.height * .02);
    canvas.scale(1.1);
    for (final deg in [26.0, -26.0]) {
      canvas.save();
      canvas.translate(100 * s, 160 * s);
      canvas.rotate(deg * math.pi / 180);
      canvas.translate(-100 * s, -160 * s);
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(76 * s, 26 * s, 48 * s, 148 * s), Radius.circular(24 * s)), paint);
      canvas.restore();
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_) => false;
}
