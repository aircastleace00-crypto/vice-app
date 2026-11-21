import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../chat/voice_call/presentation/vice_live_voice_page.dart';
import 'saved_search_page.dart';
import 'vice_finder_float.dart';
import 'vice_menus.dart';

/// Vice's new-chat screen: a headline with a shine that sweeps across and repeats, and tool cards that fade in one by one.
class ViceWelcome extends StatefulWidget {
  const ViceWelcome({super.key, required this.onPrompt});

  /// Sends [text] as a new message (used by the "Server health" card).
  final Future<void> Function(String text) onPrompt;

  @override
  State<ViceWelcome> createState() => _ViceWelcomeState();
}

class _ViceWelcomeState extends State<ViceWelcome> with TickerProviderStateMixin {
  late final AnimationController _shine = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3800),
  )..repeat();
  late final AnimationController _intro = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  )..forward();

  @override
  void dispose() {
    _shine.dispose();
    _intro.dispose();
    super.dispose();
  }

  static const Color _coral = Color(0xFFE8825A);
  static const Color _amber = Color(0xFFF2B872);

  Future<void> _url(String u) => launchUrl(Uri.parse(u), mode: LaunchMode.externalApplication);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tiles = <_Tile>[
      _Tile(Icons.video_library_outlined, 'Video finder', 'Search inside videos, by site and creator',
          () => ViceFinderFloat.open(context, 'https://vice.tailc49f8c.ts.net:8449/?app=1&t=${DateTime.now().millisecondsSinceEpoch}'), 'https://vice.tailc49f8c.ts.net:8449/'),
      _Tile(Icons.bookmarks_outlined, 'Saved search', 'X, LPSG and TikTok saves',
          () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const SavedSearchPage()))),
      _Tile(Icons.play_circle_outline, 'Drive videos', 'Browse and open in VLC',
          () => _url('http://100.123.180.107:8097/'), 'http://100.123.180.107:8097/'),
      _Tile(Icons.language, 'Vice browser', 'Remote browser on the server',
          () => _url('https://vice.tailc49f8c.ts.net:8445/'), 'https://vice.tailc49f8c.ts.net:8445/'),
      _Tile(Icons.graphic_eq, 'Live voice', 'Talk to Vice', openViceLiveVoice),
      _Tile(Icons.dns_outlined, 'Server health', 'Disk, containers, backups, temps',
          () => widget.onPrompt("Check the server's health and storage")),
    ];

    final headline = Text(
      'What can Vice do for you?',
      textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 31, fontWeight: FontWeight.w700, letterSpacing: -0.6, height: 1.15, color: Colors.white),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // base gradient + a moving highlight band that sweeps all the way across, then starts over
        AnimatedBuilder(
          animation: _shine,
          builder: (context, _) {
            final t = _shine.value; // 0..1
            return Stack(
              alignment: Alignment.center,
              children: [
                ShaderMask(
                  blendMode: BlendMode.srcIn,
                  shaderCallback: (r) => const LinearGradient(
                    colors: [Colors.white, _amber, _coral],
                    stops: [0.0, 0.62, 1.0],
                  ).createShader(r),
                  child: headline,
                ),
                ShaderMask(
                  blendMode: BlendMode.srcIn,
                  shaderCallback: (r) => LinearGradient(
                    colors: [
                      Colors.white.withValues(alpha: 0.0),
                      Colors.white.withValues(alpha: 0.95),
                      Colors.white.withValues(alpha: 0.0),
                    ],
                    stops: const [0.0, 0.5, 1.0],
                    transform: _Slide(-0.6 + t * 2.2),
                  ).createShader(Rect.fromLTWH(r.left, r.top, r.width * 0.45, r.height)),
                  child: headline,
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 10),
        FadeTransition(
          opacity: CurvedAnimation(parent: _intro, curve: const Interval(0.0, 0.35, curve: Curves.easeOut)),
          child: Text(
            'Auto picks the model. Quick is fastest. Deep researches.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14.5, color: cs.onSurfaceVariant),
          ),
        ),
        const SizedBox(height: 22),
        for (var i = 0; i < tiles.length; i++) _animatedTile(tiles[i], i),
      ],
    );
  }

  Widget _animatedTile(_Tile t, int i) {
    final start = 0.2 + i * 0.12;
    final anim = CurvedAnimation(parent: _intro, curve: Interval(start, (start + 0.4).clamp(0.0, 1.0), curve: Curves.easeOutCubic));
    return AnimatedBuilder(
      animation: anim,
      builder: (context, child) => Opacity(
        opacity: anim.value,
        child: Transform.translate(offset: Offset(0, (1 - anim.value) * 16), child: child),
      ),
      child: Padding(padding: const EdgeInsets.only(bottom: 10), child: viceLinkMenu(onOpen: t.onTap, url: t.url, shareText: t.url ?? t.title, child: _TileCard(tile: t, glow: _shine, index: i))),
    );
  }
}

class _Slide extends GradientTransform {
  const _Slide(this.percent);
  final double percent;
  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) =>
      Matrix4.translationValues(bounds.width * percent * 2.2, 0.0, 0.0);
}

class _Tile {
  const _Tile(this.icon, this.title, this.subtitle, this.onTap, [this.url]);
  final String? url;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
}

class _TileCard extends StatefulWidget {
  const _TileCard({required this.tile, required this.glow, required this.index});
  final _Tile tile;
  final Animation<double> glow;
  final int index;

  @override
  State<_TileCard> createState() => _TileCardState();
}

class _TileCardState extends State<_TileCard> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return GestureDetector(
      onTapDown: (_) => setState(() => _down = true),
      onTapCancel: () => setState(() => _down = false),
      onTapUp: (_) => setState(() => _down = false),
      onTap: widget.tile.onTap,
      child: AnimatedScale(
        scale: _down ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: AnimatedBuilder(
          animation: widget.glow,
          builder: (context, child) {
            // a slow, offset breathing glow on each card's border
            final phase = (widget.glow.value + widget.index * 0.17) % 1.0;
            final pulse = 0.5 + 0.5 * (1 - (2 * phase - 1).abs());
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: cs.surfaceContainerHighest.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Color.lerp(cs.outlineVariant.withValues(alpha: 0.5), const Color(0xFFF2B872), pulse * 0.45)!),
                boxShadow: [BoxShadow(color: const Color(0xFFE8825A).withValues(alpha: 0.05 + 0.08 * pulse), blurRadius: 18, spreadRadius: -6)],
              ),
              child: child,
            );
          },
          child: Row(
            children: [
              Icon(widget.tile.icon, color: const Color(0xFFF2B872), size: 22),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.tile.title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Text(widget.tile.subtitle, style: TextStyle(fontSize: 12.5, color: cs.onSurfaceVariant)),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: cs.onSurfaceVariant, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
