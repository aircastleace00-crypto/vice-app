import 'package:flutter/material.dart';

/// The "Vice is thinking" mark: one soft coral dot that breathes slowly, with a faint ring spreading out of it.
/// Replaces the old five-dot orbit spinner.
class ViceThinking extends StatefulWidget {
  const ViceThinking({super.key, this.size = 28, this.animate = true});
  final double size;
  final bool animate;

  @override
  State<ViceThinking> createState() => _ViceThinkingState();
}

class _ViceThinkingState extends State<ViceThinking> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800), value: 0.3);

  @override
  void initState() {
    super.initState();
    if (widget.animate) _c.repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final t = _c.value;
          final breathe = 0.5 + 0.5 * (1 - (2 * t - 1).abs()); // 0..1..0
          final dot = widget.size * (0.26 + 0.07 * breathe);
          return Stack(alignment: Alignment.center, children: [
            Opacity(
              opacity: (1 - t) * 0.35,
              child: Container(
                width: widget.size * (0.3 + 0.7 * t),
                height: widget.size * (0.3 + 0.7 * t),
                decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: const Color(0xFF5A28C0), width: 1.4)),
              ),
            ),
            Container(
              width: dot,
              height: dot,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF5A28C0),
                boxShadow: [BoxShadow(color: const Color(0xFF5A28C0).withValues(alpha: 0.35 * breathe), blurRadius: 10, spreadRadius: 1)],
              ),
            ),
          ]);
        },
      ),
    );
  }
}
