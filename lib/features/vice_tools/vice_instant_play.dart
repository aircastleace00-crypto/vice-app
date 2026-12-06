import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';

import 'vice_finder_float.dart';
import 'vice_logo.dart';

const String _api = 'https://vice.tailc49f8c.ts.net:8449';

/// Instant open for a video tapped in the Vice browser.
///
/// Order of fallbacks (the person never lands in a dead end):
///  1. the address was looked up ahead of time (prefetch): the Vice player opens in the same frame as the tap
///  2. the lookup is still running: a Vice screen (logo, dark background) covers the page at once, so the
///     system video player is never seen, and the Vice player replaces it the moment the lookup ends
///  3. the lookup fails or takes too long: the page's own video plays in place under the Vice in-page controls
///     (vice-skin.js), still not the system player
///  4. even that is missing: the page plays as it would in any browser
class ViceInstantPlay {
  ViceInstantPlay._();

  static final Map<String, _Look> _looks = {};

  static String _key(String page, String media) => '$page|$media';

  static _Look _start(String page, String media, String ref, String title) {
    final now = DateTime.now();
    _looks.removeWhere((_, v) => now.difference(v.at).inMinutes >= 15);
    return _looks.putIfAbsent(_key(page, media), () {
      final l = _Look();
      l.run(page, media, ref, title);
      return l;
    });
  }

  /// Start looking up the address in the background (no screen change). Safe to call many times.
  static void prefetch(String page, String media, String ref, String title) {
    if (!page.startsWith('http')) return;
    if (_looks.length > 24) return;
    _start(page, media, ref, title);
  }

  /// A video was tapped. Returns what the page should do next:
  ///  {'native': true}  the Vice player is open, the page must stay paused
  ///  {'play': true}    the page should play the video itself (with the Vice in-page controls)
  static Future<Map<String, dynamic>> open(
    BuildContext context, {
    required String page,
    required String media,
    required String title,
    required String ref,
    void Function(String)? log,
  }) async {
    final look = _start(page, media, ref, title);
    final overlay = Navigator.of(context, rootNavigator: true).overlay;
    if (overlay == null) return {'play': true};
    OverlayEntry? cover;
    var cancelled = false;
    if (!look.done) {
      cover = OverlayEntry(builder: (_) => _OpeningCover(onCancel: () {
            cancelled = true;
            look.cancelWait();
          }));
      overlay.insert(cover);
    }
    Map<String, dynamic>? r;
    try {
      r = await look.future.timeout(const Duration(seconds: 25), onTimeout: () => null);
    } catch (_) {
      r = null;
    }
    cover?.remove();
    if (cancelled) return {'native': true};     // he backed out: the page stays paused
    if (r == null || r['url'] == null) {
      _looks.remove(_key(page, media));          // do not keep failures
      log?.call('instant: lookup failed, using in-page controls');
      return {'play': true};
    }
    try {
      ViceFinderFloat.openNativeUrl(overlay, '${r['url']}', '${r['title'] ?? title}');
    } catch (e) {
      log?.call('instant: native open failed $e');
      return {'play': true};
    }
    return {'native': true};
  }
}

class _Look {
  final DateTime at = DateTime.now();
  final Completer<Map<String, dynamic>?> _c = Completer();
  bool done = false;
  Future<Map<String, dynamic>?> get future => _c.future;

  void cancelWait() {
    if (!_c.isCompleted) {
      _c.complete(null);
      done = true;
    }
  }

  Future<void> run(String page, String media, String ref, String title) async {
    final c = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      final rq = await c.postUrl(Uri.parse('$_api/api/webplay/resolve'));
      rq.headers.contentType = ContentType.json;
      rq.add(utf8.encode(jsonEncode({'page': page, 'media': media, 'referer': ref, 'title': title})));
      final rs = await rq.close().timeout(const Duration(seconds: 90));
      final txt = await rs.transform(utf8.decoder).join();
      if (rs.statusCode < 300) {
        final j = Map<String, dynamic>.from(jsonDecode(txt) as Map);
        if (!_c.isCompleted) _c.complete(j);
      } else if (!_c.isCompleted) {
        _c.complete(null);
      }
    } catch (_) {
      if (!_c.isCompleted) _c.complete(null);
    } finally {
      done = true;
      c.close();
    }
  }
}

/// Shown the instant a video is tapped while the address is still being looked up.
class _OpeningCover extends StatelessWidget {
  const _OpeningCover({required this.onCancel});
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Material(
        color: const Color(0xFF141418),
        child: Stack(children: [
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(center: Alignment(-0.9, -0.9), radius: 1.3, colors: [Color(0xFF43189A), Color(0xFF141418)]),
            ),
          ),
          const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
            ViceLogo(size: 72),
            SizedBox(height: 22),
            SizedBox(width: 26, height: 26, child: CircularProgressIndicator(strokeWidth: 2.5, color: Color(0xFF8B5CF6))),
          ])),
          Positioned(
            top: 0,
            left: 0,
            child: SafeArea(
              child: SizedBox(
                width: 52,
                height: 52,
                child: IconButton(icon: const Icon(Icons.close, color: Colors.white), onPressed: onCancel),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
