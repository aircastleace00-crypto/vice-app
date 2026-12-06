import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

/// Translate + Watchlist buttons on every video card (2026-12-05). State lives on the server (lists service, port 8483):
/// the watchlist, the English-translation queue (one video at a time, in the background) and the finished "Translated" videos.
const String kViceListsBase = 'https://vice.tailc49f8c.ts.net:8483';

class ViceLists extends ChangeNotifier {
  ViceLists._();
  static final ViceLists i = ViceLists._();
  Set<String> watch = {};
  Set<String> translated = {};
  Map<String, String> dub = {};
  List<Map<String, dynamic>> jobs = [];   // translate jobs still going, with progress
  DateTime _at = DateTime.fromMillisecondsSinceEpoch(0);
  bool _busy = false;
  Timer? _t;

  /// Cheap to call often: refreshes at most every 15 s, and keeps a slow timer going while anything is waiting.
  void ensure() {
    if (DateTime.now().difference(_at).inSeconds > 15) refresh();
    _t ??= Timer.periodic(const Duration(seconds: 4), (_) {
      if (jobs.isNotEmpty || dub.values.any((s) => s == 'queued' || s == 'working')) refresh();
    });
  }

  Future<void> refresh() async {
    if (_busy) return;
    _busy = true;
    try {
      final r = await http.get(Uri.parse('$kViceListsBase/api/lists/state')).timeout(const Duration(seconds: 10));
      final j = jsonDecode(r.body) as Map<String, dynamic>;
      watch = {for (final e in (j['watch'] as List? ?? const [])) '$e'};
      translated = {for (final e in ((j['translated'] as Map?) ?? const {}).keys) '$e'};
      dub = {for (final e in ((j['dub'] as Map?) ?? const {}).entries) '${e.key}': '${e.value}'};
      jobs = [for (final e in (j['jobs'] as List? ?? const [])) (e as Map).cast<String, dynamic>()];
      _at = DateTime.now();
      notifyListeners();
    } catch (_) {} finally {
      _busy = false;
    }
  }

  Future<void> _post(String path, Map<String, dynamic> body) async {
    try {
      await http.post(Uri.parse('$kViceListsBase$path'), headers: {'Content-Type': 'application/json'}, body: jsonEncode(body)).timeout(const Duration(seconds: 12));
    } catch (_) {}
  }

  Future<void> toggleWatch(String id) async {
    final on = !watch.contains(id);
    if (on) { watch = {id, ...watch}; } else { watch = {...watch}..remove(id); }
    notifyListeners();
    await _post('/api/lists/watch', {'id': id, 'on': on});
  }

  /// Translate a link (X, TikTok, ...) or any video address: the server fetches it, translates it, saves the English copy.
  Future<void> translateUrl(String url) async {
    await _post('/api/lists/dub', {'url': url});
    await refresh();
  }

  Future<void> translate(String id) async {
    dub = {...dub, id: 'queued'};
    notifyListeners();
    await _post('/api/lists/dub', {'id': id});
    refresh();
  }
}

/// The two round buttons that sit on the corner of a video picture.
class ViceCardButtons extends StatelessWidget {
  const ViceCardButtons(this.id, {super.key});
  final String id;

  void _toast(BuildContext c, String m) {
    final s = ScaffoldMessenger.maybeOf(c);
    s?.hideCurrentSnackBar();
    s?.showSnackBar(SnackBar(content: Text(m), duration: const Duration(milliseconds: 1600), behavior: SnackBarBehavior.floating));
  }

  Widget _btn(IconData icon, bool active, VoidCallback onTap, {bool spin = false}) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Center(
            child: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(color: active ? const Color(0xFF5A28C0) : const Color(0x73000000), shape: BoxShape.circle),
              child: spin
                  ? const Padding(padding: EdgeInsets.all(8), child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFFF1F1F4)))
                  : Icon(icon, size: 16, color: Colors.white),
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final L = ViceLists.i;
    L.ensure();
    return AnimatedBuilder(
      animation: L,
      builder: (context, _) {
        final st = L.dub[id];
        final busy = st == 'queued' || st == 'working';
        final done = st == 'done';
        final w = L.watch.contains(id);
        return Row(mainAxisSize: MainAxisSize.min, children: [
          _btn(done ? Icons.check_rounded : (st == 'failed' ? Icons.error_outline_rounded : Icons.translate_rounded), busy || done, () {
            if (busy) { _toast(context, 'Already in the translate queue'); return; }
            if (done) { _toast(context, 'Translated: look in the Translated group'); return; }
            L.translate(id);
            _toast(context, st == 'failed' ? 'Trying the translation again' : 'Added to the translate queue');
          }, spin: st == 'working'),
          _btn(w ? Icons.bookmark_rounded : Icons.bookmark_add_outlined, w, () {
            L.toggleWatch(id);
            _toast(context, w ? 'Removed from Watchlist' : 'Added to Watchlist');
          }),
        ]);
      },
    );
  }
}

/// Puts the buttons on the bottom-left corner of any picture.
class ViceCardActions extends StatelessWidget {
  const ViceCardActions({super.key, required this.id, required this.child});
  final String id;
  final Widget child;
  @override
  Widget build(BuildContext context) => Stack(fit: StackFit.expand, children: [child, Positioned(left: 0, bottom: 0, child: ViceCardButtons(id))]);
}
