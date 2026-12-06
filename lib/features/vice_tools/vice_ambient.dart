import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'vice_native_player.dart';

/// Round 0: the slow purple -> navy glow at the top of every screen. Never blocks touches.
class ViceAmbient extends StatefulWidget {
  const ViceAmbient({super.key});
  @override
  State<ViceAmbient> createState() => _ViceAmbientState();
}

class _ViceAmbientState extends State<ViceAmbient> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 8))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      height: 340,
      child: IgnorePointer(
        child: ValueListenableBuilder<bool>(
          valueListenable: ViceNativePlayer.fullOpen,
          builder: (_, full, kid) => AnimatedOpacity(opacity: full ? 0 : 1, duration: const Duration(milliseconds: 350), child: kid),
          child: RepaintBoundary(
          child: AnimatedBuilder(
            animation: _c,
            builder: (context, _) {
              final t = _c.value * 2 * math.pi;
              final dx = -1.0 + 0.9 * (0.5 + 0.5 * math.sin(t));
              final dy = -1.0 + 0.4 * (0.5 + 0.5 * math.cos(t * 0.8));
              return Stack(children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(center: Alignment(dx, dy), radius: .95, colors: const [Color(0x806A34D0), Color(0x00141418)]),
                  ),
                  child: const SizedBox.expand(),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(center: Alignment(1.0 - dx * .4, -1.0 - dy * .2), radius: .8, colors: const [Color(0x6616226F), Color(0x00141418)]),
                  ),
                  child: const SizedBox.expand(),
                ),
              ]);
            },
          ),
        ),
        ),
      ),
    );
  }
}

/// Screen changes: the usual iOS slide plus a soft fade.
class ViceFadeSlideTransitions extends PageTransitionsBuilder {
  const ViceFadeSlideTransitions();
  @override
  Widget buildTransitions<T>(PageRoute<T> route, BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child) {
    final slide = const CupertinoPageTransitionsBuilder().buildTransitions<T>(route, context, animation, secondaryAnimation, child);
    return FadeTransition(opacity: CurvedAnimation(parent: animation, curve: const Interval(0.0, 0.6, curve: Curves.easeOutCubic), reverseCurve: const Interval(0.3, 1.0, curve: Curves.easeInCubic)), child: slide);
  }
}
