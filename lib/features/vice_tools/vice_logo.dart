import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// The Vice neural-network mark: nodes that pulse, a coral core that glows.
class ViceLogo extends StatefulWidget {
  const ViceLogo({super.key, this.size = 32});
  final double size;

  @override
  State<ViceLogo> createState() => _ViceLogoState();
}

class _ViceLogoState extends State<ViceLogo> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 2800))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.size * 0.31),
        gradient: RadialGradient(
          center: const Alignment(-0.4, -0.5),
          radius: 1.2,
          colors: [Color.alphaBlend(const Color(0xFFE8825A).withValues(alpha: 0.28), cs.surfaceContainerHighest), cs.surface],
        ),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) => CustomPaint(painter: _LogoPainter(_c.value)),
      ),
    );
  }
}

class _LogoPainter extends CustomPainter {
  _LogoPainter(this.t);
  final double t;

  static const _pts = <Offset>[Offset(6, 9), Offset(6, 23), Offset(16, 6), Offset(16, 16), Offset(16, 26), Offset(26, 16)];
  static const _edges = <List<int>>[
    [0, 2], [0, 1], [0, 3], [1, 3], [1, 4], [2, 5], [3, 5], [4, 5], [2, 3], [3, 4],
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 32.0;
    Offset p(int i) => Offset(_pts[i].dx * s, _pts[i].dy * s);
    final link = Paint()
      ..color = const Color(0xFFF2B872).withValues(alpha: 0.5)
      ..strokeWidth = math.max(0.8, s * 0.9)
      ..style = PaintingStyle.stroke;
    for (final e in _edges) {
      canvas.drawLine(p(e[0]), p(e[1]), link);
    }
    for (var i = 0; i < _pts.length; i++) {
      final core = i == 3;
      final phase = (t + i * 0.14) % 1.0;
      final pulse = 0.55 + 0.45 * (1 - (2 * phase - 1).abs());
      if (core) {
        canvas.drawCircle(p(i), 6.5 * s, Paint()..color = const Color(0xFFE8825A).withValues(alpha: 0.25 * pulse)..maskFilter = MaskFilter.blur(BlurStyle.normal, 3 * s));
        canvas.drawCircle(p(i), 3.2 * s, Paint()..color = const Color(0xFFE8825A));
      } else {
        canvas.drawCircle(p(i), 2.3 * s, Paint()..color = const Color(0xFFF2B872).withValues(alpha: pulse));
      }
    }
  }

  @override
  bool shouldRepaint(covariant _LogoPainter old) => old.t != t;
}
