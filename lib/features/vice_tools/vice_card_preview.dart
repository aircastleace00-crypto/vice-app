import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:video_player/video_player.dart';

import 'vice_lists.dart';

/// Silent looping preview that fades in over a feed card's thumbnail (like YouTube / thisvid previews).
/// The server makes a 6 s clip once per video and caches it; while it is being made we just keep showing the thumbnail.
class ViceCardPreview extends StatefulWidget {
  const ViceCardPreview({super.key, required this.url, this.quick = false, this.probeUrl});
  final String url;
  final String? probeUrl;   // quick mode asks this address (it also tells the server to make the clip) until the clip is ready
  final bool quick;   // touch preview: try once at once, no waiting loop (no picture = keep the still thumbnail)
  @override
  State<ViceCardPreview> createState() => _ViceCardPreviewState();
}

class _ViceCardPreviewState extends State<ViceCardPreview> {
  VideoPlayerController? _c;
  bool _ready = false, _dead = false, _gaveUp = false;

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    for (var i = 0; i < (widget.quick ? 0 : 12) && !_dead; i++) {
      try {
        final r = await http.head(Uri.parse(widget.url)).timeout(const Duration(seconds: 10));
        if (r.statusCode == 200) break;
        if (r.statusCode == 404) return;     // server could not make one: keep the thumbnail
        if (r.statusCode == 405 || r.statusCode == 501) break;
      } catch (_) {}
      if (i == 11) return;
      await Future<void>.delayed(const Duration(seconds: 3));
    }
    var waited = 0;
    for (var attempt = 0; attempt < (widget.quick ? 60 : 1) && !_dead; attempt++) {
      if (widget.quick) {
        // Ask the server first (1 byte). 202 = still being made: wait and ask again. The player is only started on a real video,
        // so a "still making" answer can never be mistaken for a broken picture (that left cards stuck on the still frame).
        try {
          final r = await http.get(Uri.parse(widget.probeUrl ?? widget.url), headers: {'Range': 'bytes=0-0'}).timeout(const Duration(seconds: 12));
          if (_dead) return;
          if (r.statusCode == 202 || r.statusCode >= 500) {
            await Future<void>.delayed(const Duration(milliseconds: 1200));
            continue;
          }
          if (r.statusCode == 404) {
            if (++waited > 4) break;     // the server says it cannot make one: keep the still picture, stop the spinner
            await Future<void>.delayed(const Duration(milliseconds: 1500));
            continue;
          }
        } catch (_) {
          await Future<void>.delayed(const Duration(milliseconds: 1500));
          continue;
        }
      }
      try {
        final c = VideoPlayerController.networkUrl(Uri.parse(widget.url), videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true));
        _c = c;
        await c.initialize().timeout(const Duration(seconds: 15));
        if (_dead) {
          await c.dispose();
          return;
        }
        await c.setVolume(0);
        await c.setLooping(true);
        await c.play();
        if (mounted) setState(() => _ready = true);
        return;
      } catch (_) {
        try {
          await _c?.dispose();
        } catch (_) {}
        _c = null;
        if (!widget.quick) return;
        await Future<void>.delayed(const Duration(milliseconds: 1500));
      }
    }
    if (!_ready && mounted) setState(() => _gaveUp = true);   // stop the spinner: a slow preview is never silent, but it also never spins forever
  }

  @override
  void dispose() {
    _dead = true;
    _c?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _c;
    final showCue = widget.quick && !_ready && !_gaveUp;   // visible loading cue from the moment of the press until the clip plays
    return IgnorePointer(
      child: Stack(fit: StackFit.expand, children: [
        AnimatedOpacity(
          opacity: _ready && c != null ? 1 : 0,
          duration: const Duration(milliseconds: 300),
          child: (_ready && c != null)
              ? FittedBox(fit: BoxFit.cover, clipBehavior: Clip.hardEdge, child: SizedBox(width: c.value.size.width, height: c.value.size.height, child: VideoPlayer(c)))
              : const SizedBox.expand(),
        ),
        if (showCue)
          const Positioned(
            right: 8,
            bottom: 8,
            child: SizedBox(
              width: 22,
              height: 22,
              child: DecoratedBox(
                decoration: BoxDecoration(color: Color(0x99141418), shape: BoxShape.circle),
                child: Padding(padding: EdgeInsets.all(4), child: CircularProgressIndicator(strokeWidth: 2.5, color: Color(0xFFF1F1F4))),
              ),
            ),
          ),
      ]),
    );
  }
}


class ViceHoldPreview extends StatefulWidget {
  const ViceHoldPreview({super.key, required this.child, required this.previewUrl, this.kickUrl, this.vid});
  final String? vid;   // when set, the Translate / Watchlist buttons sit on the corner of the picture
  final Widget child;
  final String previewUrl;
  final String? kickUrl;   // asked once on first touch so the server prepares it for next time
  @override
  State<ViceHoldPreview> createState() => _ViceHoldPreviewState();
}

class _ViceHoldPreviewState extends State<ViceHoldPreview> {
  /// Which card is playing now. Pressing another card moves it there, so only one preview ever runs (phone stays smooth).
  static final ValueNotifier<Object?> _active = ValueNotifier<Object?>(null);
  static final Set<String> _kicked = {};
  bool _on = false;
  Offset? _p0;

  @override
  void initState() {
    super.initState();
    _active.addListener(_other);
  }

  @override
  void dispose() {
    _active.removeListener(_other);
    if (_active.value == this) _active.value = null;
    super.dispose();
  }

  void _other() {
    if (_on && _active.value != this && mounted) setState(() => _on = false);
  }

  void _down(PointerDownEvent e) {
    _p0 = e.position;
    _active.value = this;
    if (!_on) setState(() => _on = true);
    final k = widget.kickUrl;
    if (k != null && _kicked.add(k)) {
      http.get(Uri.parse(k)).timeout(const Duration(seconds: 10)).then((_) {}, onError: (_) {});
    }
  }

  // The preview starts the moment the finger lands and KEEPS PLAYING after it lifts (until another card is pressed or you scroll).
  void _move(PointerMoveEvent e) {
    if (_p0 != null && (e.position - _p0!).distance > 14) {
      _p0 = null;
      _stop();   // the finger is scrolling: not a preview
    }
  }

  void _stop([PointerEvent? e]) {
    if (_active.value == this) _active.value = null;
    if (_on && mounted) setState(() => _on = false);
  }

  @override
  Widget build(BuildContext context) {
    final pic = Listener(
      onPointerDown: _down,
      onPointerMove: _move,
      onPointerCancel: _stop,
      child: Stack(fit: StackFit.expand, children: [
        widget.child,
        if (_on) Positioned.fill(child: ViceCardPreview(key: ValueKey(widget.previewUrl), url: widget.previewUrl, probeUrl: widget.kickUrl, quick: true)),
      ]),
    );
    if (widget.vid == null) return pic;
    return Stack(fit: StackFit.expand, children: [pic, Positioned(left: 0, bottom: 0, child: ViceCardButtons(widget.vid!))]);
  }
}

/// StreamRecorder pictures are a strip of three frames side by side. Show ONE clean frame (the middle one):
/// [fill] = cropped to cover the box (avatars); otherwise fitted whole over a soft blurred copy (cards).
bool viceIsStrip(String url) => url.contains('thumb_small');

class ViceOneFrame extends StatelessWidget {
  const ViceOneFrame(this.url, {super.key, this.fill = false});
  final String url;
  final bool fill;

  @override
  Widget build(BuildContext context) {
    final err = Container(color: const Color(0xFF1B1B26), child: const Icon(Icons.movie_outlined, color: Color(0xFF3A3E52)));
    if (!viceIsStrip(url)) {
      return Image.network(url, fit: BoxFit.cover, cacheWidth: 520, gaplessPlayback: true, errorBuilder: (_, __, ___) => err);
    }
    return LayoutBuilder(builder: (context, c) {
      final w = c.maxWidth.isFinite ? c.maxWidth : 160.0;
      final h = c.maxHeight.isFinite ? c.maxHeight : w * 9 / 16;
      Widget middle(double boxH) => ClipRect(
            child: Align(
              alignment: Alignment.center,
              widthFactor: 1 / 3,
              child: Image.network(url, width: boxH * 16 / 9, height: boxH, fit: BoxFit.fill, gaplessPlayback: true, errorBuilder: (_, __, ___) => err),
            ),
          );
      if (fill) {
        return FittedBox(fit: BoxFit.cover, clipBehavior: Clip.hardEdge, child: SizedBox(width: h * 16 / 9 / 3, height: h, child: middle(h)));
      }
      return Stack(fit: StackFit.expand, children: [
        ImageFiltered(imageFilter: ImageFilter.blur(sigmaX: 14, sigmaY: 14), child: Image.network(url, fit: BoxFit.cover, gaplessPlayback: true, color: const Color(0x99000000), colorBlendMode: BlendMode.darken, errorBuilder: (_, __, ___) => err)),
        Center(child: middle(h)),
      ]);
    });
  }
}


/// One of the three frames of a StreamRecorder strip picture ([index] 0, 1 or 2), cropped to cover its box. Used for collages.
class ViceStripFrame extends StatelessWidget {
  const ViceStripFrame(this.url, {super.key, this.index = 1});
  final String url;
  final int index;

  @override
  Widget build(BuildContext context) {
    if (!viceIsStrip(url)) return ViceOneFrame(url, fill: true);
    final err = Container(color: const Color(0xFF1B1B26));
    return LayoutBuilder(builder: (context, c) {
      final h = c.maxHeight.isFinite ? c.maxHeight : 90.0;
      return FittedBox(
        fit: BoxFit.cover,
        clipBehavior: Clip.hardEdge,
        child: SizedBox(
          width: h * 16 / 9 / 3,
          height: h,
          child: ClipRect(
            child: Align(
              alignment: Alignment(index.clamp(0, 2) - 1.0, 0),
              widthFactor: 1 / 3,
              child: Image.network(url, width: h * 16 / 9, height: h, fit: BoxFit.fill, gaplessPlayback: true, errorBuilder: (_, __, ___) => err),
            ),
          ),
        ),
      );
    });
  }
}
