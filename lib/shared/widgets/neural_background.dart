import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// A slow, living network of glowing nodes used behind Vice's empty chat screen.
///
/// Purely decorative: ignores touches, pauses when not mounted, and uses a
/// fixed small node count so it stays cheap on battery.
class NeuralBackground extends StatefulWidget {
  const NeuralBackground({super.key, this.nodeCount = 34});

  final int nodeCount;

  @override
  State<NeuralBackground> createState() => _NeuralBackgroundState();
}

class _NeuralBackgroundState extends State<NeuralBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_Node> _nodes;

  @override
  void initState() {
    super.initState();
    final rng = math.Random(7);
    _nodes = List<_Node>.generate(widget.nodeCount, (_) => _Node.random(rng));
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 40),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return IgnorePointer(
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => CustomPaint(
            painter: _NeuralPainter(
              nodes: _nodes,
              t: _controller.value,
              nodeColor: scheme.primary,
              lineColor: scheme.tertiary == scheme.primary
                  ? scheme.primary
                  : scheme.primary,
              glowColor: scheme.outline,
            ),
            size: Size.infinite,
          ),
        ),
      ),
    );
  }
}

class _Node {
  _Node(this.x, this.y, this.dx, this.dy, this.phase, this.radius);

  factory _Node.random(math.Random r) => _Node(
    r.nextDouble(),
    r.nextDouble(),
    (r.nextDouble() - 0.5) * 0.6,
    (r.nextDouble() - 0.5) * 0.6,
    r.nextDouble() * math.pi * 2,
    1.2 + r.nextDouble() * 1.8,
  );

  final double x, y, dx, dy, phase, radius;
}

class _NeuralPainter extends CustomPainter {
  _NeuralPainter({
    required this.nodes,
    required this.t,
    required this.nodeColor,
    required this.lineColor,
    required this.glowColor,
  });

  final List<_Node> nodes;
  final double t;
  final Color nodeColor;
  final Color lineColor;
  final Color glowColor;

  Offset _pos(_Node n, Size size) {
    final a = t * math.pi * 2;
    final x = (n.x + math.sin(a + n.phase) * 0.04 * (1 + n.dx)) % 1.0;
    final y = (n.y + math.cos(a * 0.8 + n.phase) * 0.04 * (1 + n.dy)) % 1.0;
    return Offset(x * size.width, y * size.height);
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final pts = [for (final n in nodes) _pos(n, size)];
    final maxDist = math.min(size.width, size.height) * 0.28;
    final line = Paint()..strokeWidth = 0.8;
    for (var i = 0; i < pts.length; i++) {
      for (var j = i + 1; j < pts.length; j++) {
        final d = (pts[i] - pts[j]).distance;
        if (d < maxDist) {
          final k = 1 - d / maxDist;
          line.color = lineColor.withValues(alpha: 0.16 * k);
          canvas.drawLine(pts[i], pts[j], line);
        }
      }
    }
    final dot = Paint();
    for (var i = 0; i < pts.length; i++) {
      final pulse = 0.5 + 0.5 * math.sin(t * math.pi * 6 + nodes[i].phase);
      dot.color = glowColor.withValues(alpha: 0.10 + 0.10 * pulse);
      canvas.drawCircle(pts[i], nodes[i].radius * 4, dot);
      dot.color = nodeColor.withValues(alpha: 0.35 + 0.4 * pulse);
      canvas.drawCircle(pts[i], nodes[i].radius, dot);
    }
  }

  @override
  bool shouldRepaint(_NeuralPainter old) => old.t != t;
}
