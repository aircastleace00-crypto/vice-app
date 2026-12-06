// Live English dub for the native player: asks the server (what language? translate + voice ahead of the playhead) and plays the
// English voice over the video in time, with captions. Works for library videos and for videos opened from the in-app browser.
import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:audio_session/audio_session.dart';
import 'package:just_audio/just_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _base = 'https://vice.tailc49f8c.ts.net:8449';

class _Seg {
  _Seg(this.id, this.s, this.e, this.en, this.lang, this.f, this.d);
  final String id;
  final double s, e;
  final String en;
  final String? lang, f;
  final double? d;
}

class ViceLiveDub extends ChangeNotifier with WidgetsBindingObserver {
  ViceLiveDub({required this.vid, required this.getPos, required this.isPlaying, required this.setOrigVolume, required this.pause, required this.play}) {
    WidgetsBinding.instance.addObserver(this);
  }

  // after leaving the app, iOS cuts the voice players off; coming back left them dead, so the voice stayed silent
  @override
  void didChangeAppLifecycleState(AppLifecycleState st) {
    if (_disposed || st != AppLifecycleState.resumed) return;
    _revive();
  }

  Future<void> _revive() async {
    for (final p in _pl.values) {
      try { await p.stop(); } catch (_) {}
      try { await p.dispose(); } catch (_) {}
    }
    _pl.clear();
    _started.clear();
    try {
      final se = await AudioSession.instance;
      await se.setActive(true);
    } catch (_) {}
    _setMuted(false);
    notifyListeners();
  }

  /// Id for the server: a library id, or "p" + token for a video that came through the in-app browser. null = not supported.
  static String? idFor(String id, String? url) {
    if (id.isNotEmpty) return id;
    final m = RegExp(r'/api/p/([A-Za-z0-9_-]+)').firstMatch(url ?? '');
    return m == null ? null : 'p${m[1]}';
  }

  final String vid;
  final double Function() getPos;
  final bool Function() isPlaying;
  final void Function(double) setOrigVolume;
  final void Function() pause, play;

  bool on = false, auto = true, caps = true, nofile = false;
  String voice = 'auto', orig = 'mute', status = 'none', lang = '', langName = '';
  String? err;
  bool hold = false;
  String holdMsg = '';
  List<List<double>> ready = [];
  List<Map<String, dynamic>> voices = [];
  final Map<String, _Seg> _segs = {};
  final Map<String, AudioPlayer> _pl = {};
  final Set<String> _started = {};
  Timer? _tick, _poll;
  bool _polling = false, _detected = false, _autoDone = false, _disposed = false;
  int _holdSince = 0, _lastHoldEnd = 0;
  double _lastPos = 0;
  SharedPreferences? _p;
  bool _muted = false;

  _Seg? get current {
    final t = getPos();
    _Seg? c;
    for (final s in _segs.values) {
      if (t >= s.s - 0.05 && t <= s.e + 0.4) c = s;
    }
    return c;
  }

  bool get foreign => lang.isNotEmpty && lang != 'en';

  /// small always-visible tag so you can tell the translation is running
  String get statusTag {
    if (lang.isEmpty) return '🌐 checking the language…';
    if (lang == 'en') return '🌐 English: nothing to translate';
    if (!on) return '🌐 $langName · translation off';
    final st = const {'listening': ' · listening…', 'translating': ' · translating…', 'voicing': ' · voicing…'}[status] ?? '';
    return '🌐 $langName → English$st';
  }

  Future<void> start() async {
    _p = await SharedPreferences.getInstance();
    auto = _p!.getBool('vld_auto') ?? true;
    voice = _p!.getString('vld_voice') ?? 'auto';
    orig = _p!.getString('vld_orig') ?? 'mute';
    caps = _p!.getBool('vld_caps') ?? true;
    on = _p!.getBool('vld_on_$vid') ?? false;
    _tick = Timer.periodic(const Duration(milliseconds: 100), (_) => _onTick());
    _poll = Timer.periodic(const Duration(milliseconds: 2500), (_) => _doPoll());
    _doPoll();
    http.get(Uri.parse('$_base/api/dub/voices')).then((r) {
      voices = (jsonDecode(r.body)['voices'] as List).cast<Map<String, dynamic>>();
      notifyListeners();
    }).catchError((_) {});
  }

  @override
  void dispose() {
    _disposed = true;
    WidgetsBinding.instance.removeObserver(this);
    _tick?.cancel();
    _poll?.cancel();
    _stopAll();
    for (final p in _pl.values) {
      p.dispose();
    }
    _pl.clear();
    setOrigVolume(1);
    super.dispose();
  }

  Future<void> _doPoll() async {
    if (_polling || _disposed) return;
    _polling = true;
    try {
      if (on || !_detected) {
        final r = await http.post(Uri.parse('$_base/api/video/$vid/dub/want'), headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'t': getPos(), 'voice': voice, 'mode': on ? 'dub' : 'detect'})).timeout(const Duration(seconds: 12));
        if (r.statusCode == 404) {
          nofile = true;
        } else {
          err = null;
        }
      }
      if (nofile && !on) return;
      final t = getPos();
      final r = await http.get(Uri.parse('$_base/api/video/$vid/dub/state?voice=${Uri.encodeComponent(voice)}&since=${(t - 20).clamp(0, 1e9)}')).timeout(const Duration(seconds: 12));
      final j = jsonDecode(r.body) as Map<String, dynamic>;
      status = (j['status'] ?? 'none') as String;
      lang = (j['lang'] ?? '') as String;
      langName = (j['lang_name'] ?? lang) as String;
      ready = ((j['ready'] ?? []) as List).map((e) => [(e[0] as num).toDouble(), (e[1] as num).toDouble()]).toList();
      for (final s in (j['segs'] as List)) {
        _segs[s['id'] as String] = _Seg(s['id'] as String, (s['s'] as num).toDouble(), (s['e'] as num).toDouble(), (s['en'] ?? '') as String, s['lang'] as String?, s['f'] as String?, (s['d'] as num?)?.toDouble());
      }
      if (lang.isNotEmpty) _detected = true;
      if (foreign && auto && !_autoDone && _p?.getBool('vld_on_$vid') == null) {
        _autoDone = true;
        setOn(true);
      }
      notifyListeners();
    } catch (_) {
    } finally {
      _polling = false;
    }
  }

  void setOn(bool v) {
    on = v;
    _p?.setBool('vld_on_$vid', v);
    if (v) {
      _beginHold('Getting the English voice ready…');
    } else {
      _stopAll();
      _endHold(false);
      _setMuted(false);
    }
    _doPoll();
    notifyListeners();
  }

  void setVoice(String v) {
    voice = v;
    _p?.setString('vld_voice', v);
    _segs.clear();
    _stopAll();
    ready = [];
    if (on) _beginHold('Changing the voice…');
    _doPoll();
    notifyListeners();
  }

  void setOrig(String v) {
    orig = v;
    _p?.setString('vld_orig', v);
    _setMuted(false);
    notifyListeners();
  }

  void setCaps(bool v) {
    caps = v;
    _p?.setBool('vld_caps', v);
    notifyListeners();
  }

  void setAuto(bool v) {
    auto = v;
    _p?.setBool('vld_auto', v);
    notifyListeners();
  }

  bool _readyAt(double x) => ready.any((r) => r[0] <= x + 0.01 && x < r[1] - 0.01);

  void _beginHold(String msg) {
    if (hold || !on || !foreign && lang.isNotEmpty) return;
    if (_readyAt(getPos() + 6)) return;
    hold = true;
    holdMsg = msg;
    _holdSince = DateTime.now().millisecondsSinceEpoch;
    _wasPlaying = isPlaying();
    pause();
    notifyListeners();
  }

  bool _wasPlaying = false;
  void skipHold() => _endHold(true);
  void _endHold(bool resume) {
    if (!hold) return;
    hold = false;
    _lastHoldEnd = DateTime.now().millisecondsSinceEpoch;
    if (resume && _wasPlaying) play();
    notifyListeners();
  }

  void _stopAll() {
    for (final p in _pl.values) {
      p.stop();
    }
    _started.clear();
  }

  void _setMuted(bool m) {
    if (m == _muted) return;
    _muted = m;
    setOrigVolume(m ? (orig == 'quiet' ? 0.12 : 0.0) : 1.0);
  }

  Future<void> _prep(_Seg s) async {
    if (_pl.containsKey(s.id) || s.f == null || _pl.length > 12) return;
    final p = AudioPlayer();
    _pl[s.id] = p;
    try {
      await p.setUrl('$_base/api/video/$vid/dub/a/${s.f}');
    } catch (_) {
      _pl.remove(s.id);
      p.dispose();
    }
  }

  void _onTick() {
    if (_disposed) return;
    final t = getPos(), playing = isPlaying();
    if ((t - _lastPos).abs() > 1.2 && playing) _stopAll(); // a jump (seek)
    _lastPos = t;
    if (!on) return;
    if (hold) {
      final waited = DateTime.now().millisecondsSinceEpoch - _holdSince;
      if (_readyAt(t + 6) || waited > 30000 || status == 'ready') _endHold(true);
      return;
    }
    if (playing && foreign && !_readyAt(t + 1.2) && const ['listening', 'translating', 'voicing'].contains(status) && DateTime.now().millisecondsSinceEpoch - _lastHoldEnd > 45000) {
      _beginHold('Catching up with the translation…');
      return;
    }
    if (!playing) {
      for (final p in _pl.values) {
        if (p.playing) p.pause();
      }
      return;
    }
    var inSeg = false;
    for (final s in _segs.values) {
      if (s.f == null || s.lang == 'en') continue;
      final dur = s.d ?? (s.e - s.s);
      if (t >= s.s - 0.15 && t <= s.s + dur + 0.15) inSeg = true;
      if (s.s > t - 0.1 && s.s < t + 12) _prep(s);
      if (_started.contains(s.id) || s.s > t + 0.05 || s.s + dur < t - 0.1) continue;
      final p = _pl[s.id];
      if (p == null || p.processingState != ProcessingState.ready) continue;
      _started.add(s.id);
      if (t - s.s > 0.2) p.seek(Duration(milliseconds: ((t - s.s) * 1000).round()));
      p.play();
    }
    _setMuted(inSeg);
    // free finished players
    final gone = <String>[];
    for (final e in _pl.entries) {
      final s = _segs[e.key];
      if (s != null && s.s + (s.d ?? 5) < t - 4) gone.add(e.key);
    }
    for (final k in gone) {
      _pl.remove(k)?.dispose();
      _started.remove(k);
    }
  }

  // ---------------------------------------------------------------- UI

  String get line {
    if (err != null) return err!;
    if (nofile) return 'This video cannot be translated yet (not stored on the server).';
    if (lang.isEmpty) return 'Checking what language is spoken…';
    if (lang == 'en') return 'Spoken in English: nothing to translate.';
    final st = const {'listening': 'listening', 'translating': 'translating', 'voicing': 'voicing'}[status];
    return '$langName detected${on ? ' · English voice on${st != null ? ' ($st…)' : ''}' : ' · tap to hear it in English'}';
  }

  /// the 🌐 button for the control rows
  Widget button(BuildContext context) => ListenableBuilder(
        listenable: this,
        builder: (_, __) => IconButton(
          tooltip: 'Live translation',
          onPressed: () => showSheet(context),
          icon: Icon(Icons.translate_rounded, color: on ? const Color(0xFF5A28C0) : (foreign ? Colors.white : Colors.white70)),
        ),
      );

  /// captions + "language → English" tag + the "getting ready" hold
  Widget overlay() => ListenableBuilder(
        listenable: this,
        builder: (_, __) {
          final c = current;
          return Stack(children: [
            if (!nofile)
              Positioned(
                left: 10,
                top: 56,
                child: IgnorePointer(child: Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(10)), child: Text(statusTag, style: TextStyle(color: on && foreign ? Colors.white : Colors.white60, fontSize: 12, fontWeight: FontWeight.w600)))),
              ),
            if (on && caps && c != null && c.lang != 'en' && c.en.isNotEmpty)
              Positioned(
                left: 16,
                right: 16,
                bottom: 120,
                child: IgnorePointer(child: Center(child: Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), decoration: BoxDecoration(color: Colors.black.withOpacity(.72), borderRadius: BorderRadius.circular(8)), child: Text(c.en, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600))))),
              ),
            if (hold)
              Positioned.fill(
                child: GestureDetector(
                  onTap: skipHold,
                  child: Container(color: Colors.black45, alignment: Alignment.center, padding: const EdgeInsets.all(24), child: Text('$holdMsg\n(tap to skip)', textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600))),
                ),
              ),
          ]);
        },
      );

  Future<void> showSheet(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF17171D),
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => ListenableBuilder(
        listenable: this,
        builder: (_, __) => SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                const Text('🌐', style: TextStyle(fontSize: 24)),
                const SizedBox(width: 10),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Live English translation', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                  Text(line, style: const TextStyle(color: Colors.white54, fontSize: 12.5)),
                ])),
                if (foreign) Switch(value: on, activeColor: const Color(0xFF5A28C0), onChanged: setOn),
              ]),
              const SizedBox(height: 12),
              const Text('Voice', style: TextStyle(color: Colors.white70, fontSize: 13)),
              Row(children: [
                Expanded(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    dropdownColor: const Color(0xFF24242C),
                    value: voices.any((v) => v['key'] == voice) ? voice : null,
                    items: [for (final v in voices) DropdownMenuItem(value: v['key'] as String, child: Text(v['name'] as String, style: const TextStyle(color: Colors.white, fontSize: 14)))],
                    onChanged: (v) {
                      if (v != null) setVoice(v);
                    },
                  ),
                ),
                TextButton(onPressed: _sample, child: const Text('Hear it')),
              ]),
              const Text('Original sound while the voice talks', style: TextStyle(color: Colors.white70, fontSize: 13)),
              Wrap(spacing: 8, children: [
                for (final (k, l) in const [('mute', 'Off'), ('quiet', 'Quiet'), ('normal', 'Keep')])
                  ChoiceChip(label: Text(l), selected: orig == k, onSelected: (_) => setOrig(k)),
              ]),
              SwitchListTile(contentPadding: EdgeInsets.zero, title: const Text('English captions', style: TextStyle(color: Colors.white, fontSize: 14)), value: caps, onChanged: setCaps),
              SwitchListTile(contentPadding: EdgeInsets.zero, title: const Text('Turn on by itself for other languages', style: TextStyle(color: Colors.white, fontSize: 14)), value: auto, onChanged: setAuto),
            ]),
          ),
        ),
      ),
    );
  }

  Future<void> _sample() async {
    final p = AudioPlayer();
    try {
      await p.setUrl('$_base/api/dub/sample?voice=${Uri.encodeComponent(voice)}');
      await p.play();
    } catch (_) {}
    p.dispose();
  }
}
