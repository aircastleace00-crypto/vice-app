import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'vice_live_dub.dart';

const String kViceFinderBase = 'https://vice.tailc49f8c.ts.net:8449';
const MethodChannel _av = MethodChannel('vice/av');

void _log(String m) {
  http.post(Uri.parse('$kViceFinderBase/api/clientlog'), headers: {'Content-Type': 'text/plain'}, body: jsonEncode({'m': 'NATIVE $m', 'ua': 'app', 'page': 'native'})).catchError((_) => http.Response('', 0));
}

/// Native Video finder player. The picture is an Apple AVPlayer layer drawn by our own Swift code
/// (see ViceAVBridge in ios/Runner/AppDelegate.swift); this file is the controls on top:
/// a timeline whose cursor stays put while the time marks slide past, speed-sensitive scrubbing,
/// hold-to-scroll, pinch to resize the window, double / triple tap = skip 5 seconds each, category searches.
class ViceNativePlayer extends StatefulWidget {
  const ViceNativePlayer({super.key, this.id = '', this.url, this.title = '', this.start = 0, required this.onClose, this.onMinimize, this.queueLabel, this.onNextVideo, this.onPrevVideo});
  /// "Watch all" queue: label like "♥ 142 · 1 of 217" and the next / previous video buttons
  final String? queueLabel;
  final VoidCallback? onNextVideo;
  final VoidCallback? onPrevVideo;
  final String id;
  /// direct video address (Drive, clips, Photos): same player, without the finder's search categories
  final String? url;
  final String title;
  final double start;
  final void Function(double position) onClose;
  final void Function(double position, bool playing)? onMinimize;

  /// If this video is already open (full or in the corner), bring it back to full size and return true.
  static bool expandIfSame(String id) => _ViceNativePlayerState._expandIfSame(id);

  @override
  State<ViceNativePlayer> createState() => _ViceNativePlayerState();
}

class _Hit {
  _Hit(this.t, this.weak);
  final double t;
  final bool weak;
}

class _ViceNativePlayerState extends State<ViceNativePlayer> with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  static _ViceNativePlayerState? _cur;
  static bool _expandIfSame(String id) {
    final c = _cur;
    if (c == null || !c.mounted || c.widget.id != id) return false;
    c._expand();
    return true;
  }

  static const cats = <(String, String)>[
    ('muscles', '💪 Muscles'),
    ('bulge', '🍆 Bulge'),
    ('underwear', '🩲 Underwear'),
    ('sweaty', '💦 Sweaty'),
    ('nude', '🔥 Nude'),
    ('gym', '🏋️ Gym'),
    ('flex', '🦾 Flex'),
    ('enter', '🚶 Walks in'),
  ];
  static const colors = <Color>[Color(0xFFE8864A), Color(0xFF6EA8FF), Color(0xFF5CD6A0), Color(0xFFE56BA8), Color(0xFFF2D04D), Color(0xFFB48CFF)];

  String _title = '';
  String _sub = '';
  double _dur = 1;
  String? _error;
  bool _ready = false, _playing = false, _hasScrub = false;

  // timeline
  final ValueNotifier<double> _pos = ValueNotifier<double>(0); // real position (polled / scrubbed)
  final ValueNotifier<double> _disp = ValueNotifier<double>(0); // smooth position shown by the cursor (60 per second)
  final ValueNotifier<double> _a = ValueNotifier<double>(0); // start of the visible window; it only moves when the cursor nears an edge
  double _polledPos = 0;
  int _polledAt = 0;
  Timer? _anim;
  bool _ui = true;
  double _viewLen = 300;
  bool _scrubbing = false, _moved = false, _wasPlaying = false, _pinching = false;
  double _x0 = 0, _lastX = 0, _v = 0, _w = 360;
  int _lastMs = 0, _lastMoveMs = 0, _downMs = 0;
  final Map<int, double> _ptrs = {};
  double _pinchD0 = 1, _pinchLen0 = 600;
  Timer? _poll, _drift, _save, _scrubProbe;
  double? _want;
  bool _seeking = false;
  bool _fs = false;
  bool _info = false, _hideCtl = false;
  String _flash = '';
  Timer? _flashT;
  ViceLiveDub? _dub; // live English translation

  // taps on the picture
  int _lastTapMs = 0;
  Timer? _singleT;
  Offset? _tapDown;
  // free-form zoom of the picture + follow-the-finger swipe
  double _zs = 1, _ztx = 0, _zty = 0, _zs0 = 1, _bw = 400, _bh = 800, _dragP = 0, _dragDy = 0;
  Offset _zt0 = Offset.zero, _zm0 = Offset.zero;
  bool _drag = false;
  void _xf(double s, double tx, double ty, {double d = 0}) {
    _av.invokeMethod('xform', {'s': s, 'tx': tx, 'ty': ty, 'd': d}).catchError((e) {});
  }

  void _resetZoom({bool animate = false}) {
    _zs = 1;
    _ztx = 0;
    _zty = 0;
    _info = false;
    _xf(1, 0, 0, d: animate ? 0.2 : 0);
  }

  void _clampPan() {
    final mx = (_zs - 1) * _bw / 2, my = (_zs - 1) * _bh / 2;
    _ztx = _ztx.clamp(-mx, mx).toDouble();
    _zty = _zty.clamp(-my, my).toDouble();
  }

  // ---- one player: full screen <-> corner player (the pull follows your finger), full-screen button, fill zoom
  late final AnimationController _mc = AnimationController(vsync: this, duration: const Duration(milliseconds: 240));
  bool _mini = false, _forceLand = false, _lockPortrait = false, _filled = false, _ovBusy = false;
  double _vw = 0, _vh = 0, _mx = -1, _my = -1, _hOff = 0, _fv = 0, _hLast = 0;
  int _hLastMs = 0;
  Timer? _hTimer;

  Rect _miniRect(Size sz, EdgeInsets pad) {
    final ar = (_vw > 0 && _vh > 0) ? (_vw / _vh).clamp(0.5, 1.9).toDouble() : 16 / 9;
    final mw = ar >= 1 ? sz.width * 0.56 : sz.width * 0.34;
    final mh = mw / ar;
    final x = (_mx < 0 ? sz.width - mw - 10 : _mx).clamp(0.0, math.max(0.0, sz.width - mw)).toDouble();
    final y = (_my < 0 ? sz.height - mh - pad.bottom - 90 : _my).clamp(pad.top, math.max(pad.top, sz.height - mh - pad.bottom)).toDouble();
    return Rect.fromLTWH(x, y, mw, mh);
  }

  void _applyOrient(bool land) {
    if (_lockPortrait || _mini) {
      SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
    } else if (_forceLand) {
      SystemChrome.setPreferredOrientations(const [DeviceOrientation.landscapeRight, DeviceOrientation.landscapeLeft]);
    } else {
      SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    }
    SystemChrome.setEnabledSystemUIMode(land ? SystemUiMode.immersiveSticky : SystemUiMode.edgeToEdge);
  }

  // full-screen button: the picture turns sideways (the video keeps playing; nothing is reopened)
  void _goFs() {
    HapticFeedback.selectionClick();
    setState(() {
      _forceLand = true;
      _lockPortrait = false;
    });
    _applyOrient(true);
  }

  // swipe down (or the exit button) while full screen = back to the upright screen, still playing
  void _exitFs() {
    HapticFeedback.selectionClick();
    if (_forceLand) {
      _forceLand = false;
      SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
      Future<void>.delayed(const Duration(milliseconds: 900), () {
        if (mounted && !_lockPortrait && !_mini && !_forceLand) SystemChrome.setPreferredOrientations(DeviceOrientation.values);
      });
    } else {
      // the phone itself is held sideways: stay upright until the full-screen button is pressed
      _lockPortrait = true;
      SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
    }
    setState(() {});
  }

  // swipe down from the full picture: the picture shrinks to the top (its natural size) and the tags / searches show below it
  double _infoS = 1;
  double _infoVidH() {
    final a = (_vw > 0 && _vh > 0) ? _vw / _vh : 16 / 9;
    final fw = math.min(_bw, _bh * a), fh = fw / a;
    final box = math.min(fh, math.max(_bw * 9 / 16, _bh * 0.34));
    _infoS = math.min(1.0, box / fh);
    return fh * _infoS;
  }

  void _infoOn() {
    if (_info || _mini || _fs) return;
    HapticFeedback.selectionClick();
    final top = MediaQuery.of(context).padding.top;
    _info = true;
    _ui = true;
    if (widget.onMinimize != null) _mc.animateTo(0, duration: const Duration(milliseconds: 140), curve: Curves.easeOut);
    final vh = _infoVidH();
    _xf(_infoS, 0, top + vh / 2 - _bh / 2, d: 0.22);
    setState(() => _dragP = 0);
  }

  void _infoOff() {
    if (!_info) return;
    HapticFeedback.selectionClick();
    _info = false;
    _xf(1, 0, 0, d: 0.2);
    setState(() {});
  }

  void _goMini() {
    if (widget.onMinimize == null) {
      _xf(0.5, 0, _bh * 0.55, d: 0.16);
      final pos = _pos.value;
      Future<void>.delayed(const Duration(milliseconds: 170), () {
        if (mounted) widget.onClose(pos);
      });
      return;
    }
    HapticFeedback.selectionClick();
    _resetZoom();
    _filled = false;
    _mini = true;
    _lockPortrait = true;
    SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    setState(() {});
    _mc.animateTo(1, duration: const Duration(milliseconds: 220), curve: Curves.easeOut);
    widget.onMinimize!(_pos.value, _playing);
  }

  void _expand() {
    _mini = false;
    _lockPortrait = false;
    _forceLand = false;
    _ui = true;
    SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    setState(() {});
    _mc.animateTo(0, duration: const Duration(milliseconds: 240), curve: Curves.easeOut);
  }

  double _fillRatio() {
    if (_vw < 1 || _vh < 1) return 1;
    final fit = math.min(_bw / _vw, _bh / _vh), fill = math.max(_bw / _vw, _bh / _vh);
    return fill / fit;
  }

  // landscape video on an upright phone (or the reverse): fill the whole screen, cropping the edges
  void _toggleFill() {
    if (!_filled && (_zs - 1).abs() > 0.03) {
      // freely zoomed: the button puts the picture back to normal
      HapticFeedback.selectionClick();
      _resetZoom(animate: true);
      return;
    }
    final r = _fillRatio();
    if (r < 1.03) return;
    HapticFeedback.selectionClick();
    setState(() => _filled = !_filled);
    _zs = _filled ? r : 1;
    _ztx = 0;
    _zty = 0;
    _xf(_zs, 0, 0, d: 0.22);
  }

  Future<void> _ovSeek(double t) async {
    if (_ovBusy) return;
    _ovBusy = true;
    try {
      await _av.invokeMethod('seek', {'t': t, 'fast': true});
    } catch (_) {}
    _ovBusy = false;
  }

  // press-and-hold scrubbing on the picture: the further you slide from where you pressed (and the faster you slid), the faster it runs
  double _hVel = 0; // finger speed along the screen, px per second, signed
  double _jogBase = 0; // 2.0 when the scrub started from a press-and-hold (2x keeps going while the finger rests)
  bool _noRev = false, _tlDirect = false, _tlJog = false;
  Timer? _tlHoldT;
  void _hTick() {
    if (!_hSeek) {
      _skimming = false;
      _hTimer?.cancel();
      return;
    }
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final idle = nowMs - _hLastMs;
    var v = _hVel;
    if (idle > 50) v *= math.pow(0.5, (idle - 50) / 50.0).toDouble(); // finger stopped: the extra speed dies away fast
    // a whole screen width per second = about 75 seconds of video per second, on top of the base speed (2x after a hold)
    final spS = v / math.max(200.0, _bw) * 75;
    final r = _jogBase + spS;
    final sp = r.abs();
    if (_jogBase == 0 && sp < 0.8) {
      // (almost) still: hold the picture where it is
      if (_skimming && !_hBusy) {
        _hBusy = true;
        _skimming = false;
        () async {
          try {
            await _av.invokeMethod('skimStop');
            final m = await _av.invokeMethod<Map<Object?, Object?>>('state');
            if (m != null) _pos.value = (m['pos'] as num).toDouble();
            await _av.invokeMethod('scrubBegin');
          } catch (_) {}
          _hBusy = false;
        }();
      }
      if (mounted && _flash.isNotEmpty && sp < 0.3) setState(() => _flash = '');
      return;
    }
    final fwd = r > 0;
    // real playback up to 12x forward (sound kept, sped up) and up to 8x backward (picture only): smooth, not choppy
    if (sp <= (fwd ? 12 : 8) && (fwd || (!_noRev && sp >= 0.8))) {
      if (_hBusy) return;
      _hBusy = true;
      () async {
        try {
          final rr = fwd ? math.max(1.0, sp).toDouble() : -sp;
          final ok = await _av.invokeMethod<bool>('jog', {'r': rr});
          if (ok == true) {
            _skimming = true;
          } else if (!fwd) {
            _noRev = true;
          }
          final m = await _av.invokeMethod<Map<Object?, Object?>>('state');
          if (m != null && _hSeek) {
            _pos.value = (m['pos'] as num).toDouble();
            if (mounted) setState(() => _flash = '${fwd ? '▶▶' : '◀◀'} ${sp.toStringAsFixed(sp < 10 ? 1 : 0)}x  ${fmt(_pos.value)}');
          }
        } catch (_) {}
        _hBusy = false;
      }();
      return;
    }
    if (_skimming) {
      if (_hBusy) return;
      _hBusy = true;
      _skimming = false;
      () async {
        try {
          await _av.invokeMethod('skimStop');
          final m = await _av.invokeMethod<Map<Object?, Object?>>('state');
          if (m != null) _pos.value = (m['pos'] as num).toDouble();
          await _av.invokeMethod('scrubBegin');
        } catch (_) {}
        _hBusy = false;
      }();
      return;
    }
    final t = (_pos.value + (fwd ? 1 : -1) * math.min(600.0, sp) * 0.033).clamp(0, _dur).toDouble();
    _pos.value = t;
    _scrubSeek(t);
    if (mounted) setState(() => _flash = '${fwd ? '▶▶' : '◀◀'} ${fmt(t)}');
  }
  bool _skimming = false, _hBusy = false;

  void _dragEnd() {
    final dy = _dragDy;
    final quick = DateTime.now().millisecondsSinceEpoch - _tapDownMs < 260;
    _drag = false;
    _tapDown = null;
    if (dy < -90 && _info) {
      _infoOff();
      return;
    }
    if (dy > 90 || (dy > 40 && quick)) {
      if (_fs) {
        _exitFs();
      } else if (!_info && !_direct) {
        _infoOn();
      } else {
        _goMini();
      }
      return;
    }
    if (widget.onMinimize == null) {
      _xf(1, 0, 0, d: 0.2);
      setState(() => _dragP = 0);
    } else if (!_mini) {
      _mc.animateTo(0, duration: const Duration(milliseconds: 180), curve: Curves.easeOut);
      setState(() {});
    }
  }
  int _tapDownMs = 0;

  final Set<String> _on = {};
  final Map<String, List<_Hit>> _hits = {};
  // your own pins (saved on the server, same as the web page)
  final List<({int id, double t})> _pins = [];

  @override
  void initState() {
    super.initState();
    _refT = Timer.periodic(const Duration(seconds: 40), (_) => _refreshTags());
    Future<void>.delayed(const Duration(milliseconds: 1200), _restoreTags);
    WidgetsBinding.instance.addObserver(this);
    _cur = this;
    _init();
    final dubId = ViceLiveDub.idFor(widget.id, widget.url);
    if (dubId != null) {
      _dub = ViceLiveDub(
        vid: dubId,
        getPos: () => _playing ? (_polledPos + (DateTime.now().millisecondsSinceEpoch - _polledAt) / 1000.0).clamp(0, _dur).toDouble() : _polledPos,
        isPlaying: () => _playing,
        setOrigVolume: (v) => _av.invokeMethod('volume', {'v': v}).catchError((e) {}),
        pause: () => _av.invokeMethod('pause').catchError((e) {}),
        play: () => _av.invokeMethod('play').catchError((e) {}),
      )..start();
    }
  }

  bool get _direct => widget.url != null;
  String get _prefKey => 'vice_video_pos_${widget.id.isNotEmpty ? widget.id : widget.url}';

  Future<void> _initDirect() async {
    _title = widget.title;
    double start = widget.start;
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = (prefs.getInt(_prefKey) ?? 0) / 1000.0;
      if (start <= 1 && saved > 3) start = saved;
    } catch (_) {}
    try {
      await _av.invokeMethod('open', {'url': widget.url, 'scrub': ''});
      if (start > 1) await _av.invokeMethod('seek', {'t': start, 'fast': false});
      await _av.invokeMethod('play');
    } catch (e) {
      _error = 'Could not open this video: $e';
    }
    if (!mounted) return;
    _anim = Timer.periodic(const Duration(milliseconds: 16), (_) => _frame());
    _poll = Timer.periodic(const Duration(milliseconds: 80), (_) => _tick());
    _save = Timer.periodic(const Duration(seconds: 5), (_) => _saveRes());
    if (mounted) setState(() {});
  }

  Future<String> _finderPlaybackUrl() async {
    final base = '$kViceFinderBase/api/video/${widget.id}';
    final response = await http.get(Uri.parse(base)).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) throw Exception('Video is unavailable');
    final info = jsonDecode(response.body) as Map<String, dynamic>;
    if (info['has_file'] == true) return '$base/file';
    try {
      final response = await http.get(Uri.parse('$base/stream')).timeout(const Duration(seconds: 90));
      if (response.statusCode == 200) {
        final stream = jsonDecode(response.body) as Map<String, dynamic>;
        if (stream['native'] != false && stream['url'] is String) return stream['url'] as String;
      }
    } catch (_) {}
    if (!mounted) throw Exception('Player closed');
    setState(() => _error = 'Preparing this video. It will play here when ready…');
    final queued = await http.post(Uri.parse('$base/fetch'), headers: {'Content-Type': 'application/json'}, body: '{}').timeout(const Duration(seconds: 15));
    if (queued.statusCode != 200 && queued.statusCode != 409) throw Exception('Could not prepare this video');
    for (var attempt = 0; attempt < 600 && mounted; attempt++) {
      await Future<void>.delayed(const Duration(seconds: 3));
      if (!mounted) throw Exception('Player closed');
      final response = await http.get(Uri.parse(base)).timeout(const Duration(seconds: 15));
      if (response.statusCode != 200) continue;
      final info = jsonDecode(response.body) as Map<String, dynamic>;
      if (info['has_file'] == true) {
        setState(() => _error = null);
        return '$base/file';
      }
      final job = info['job'];
      if (job is Map && job['state'] == 'error') throw Exception('Video preparation failed. Reopen to retry.');
    }
    throw Exception('Video is still preparing. Reopen it in a moment.');
  }

  Future<void> _init() async {
    if (_direct) return _initDirect();
    try {
      final info = jsonDecode((await http.get(Uri.parse('$kViceFinderBase/api/video/${widget.id}')).timeout(const Duration(seconds: 15))).body) as Map<String, dynamic>;
      _title = (info['title'] ?? '') as String;
      _dur = ((info['duration'] ?? 1) as num).toDouble();
      _sub = [info['creator'], info['site']].where((e) => e != null && e != 'Unknown' && e != 'Other').join(' · ');
      _viewLen = math.min(300, _dur);
      final rs = ((info['resume'] ?? 0) as num).toDouble();
      if (widget.start <= 1 && rs > 3 && rs < _dur - 5) _resume = rs;
      _pins
        ..clear()
        ..addAll([for (final p in (info['pins'] as List? ?? const [])) (id: ((p['id'] ?? 0) as num).toInt(), t: ((p['t'] ?? 0) as num).toDouble())]);
    } catch (_) {}
    String scrubUrl = '';
    try {
      final r = await http.get(Uri.parse('$kViceFinderBase/api/video/${widget.id}/scrub'), headers: {'Range': 'bytes=0-0'}).timeout(const Duration(seconds: 10));
      if (r.statusCode == 200 || r.statusCode == 206) scrubUrl = '$kViceFinderBase/api/video/${widget.id}/scrub';
    } catch (_) {}
    try {
      final playbackUrl = await _finderPlaybackUrl();
      if (!mounted) return;
      await _av.invokeMethod('open', {'url': playbackUrl, 'scrub': scrubUrl});
      _hasScrub = scrubUrl.isNotEmpty;
      final st = widget.start > 1 ? widget.start : _resume;
      if (st > 1) await _av.invokeMethod('seek', {'t': st, 'fast': false});
      await _av.invokeMethod('play');
    } catch (e) {
      _error = 'Could not open this video: $e';
    }
    if (!mounted) return;
    _anim = Timer.periodic(const Duration(milliseconds: 16), (_) => _frame());
    _poll = Timer.periodic(const Duration(milliseconds: 80), (_) => _tick());
    _save = Timer.periodic(const Duration(seconds: 5), (_) => _saveRes());
    if (!_hasScrub) _probeScrub(0);
    if (mounted) setState(() {});
  }

  Future<void> _probeScrub(int n) async {
    if (!mounted || _hasScrub || n > 60) return;
    try {
      final u = '$kViceFinderBase/api/video/${widget.id}/scrub';
      final r = await http.get(Uri.parse(u), headers: {'Range': 'bytes=0-0'}).timeout(const Duration(seconds: 10));
      if (r.statusCode == 200 || r.statusCode == 206) {
        _hasScrub = (await _av.invokeMethod<bool>('setScrub', {'url': u})) ?? false;
        if (mounted) setState(() {});
        return;
      }
    } catch (_) {}
    _scrubProbe = Timer(const Duration(seconds: 20), () => _probeScrub(n + 1));
  }

  bool _wasPlayingBg = false;

  // leaving the app mid-gesture used to leave a half-finished scrub or 2x behind (a second frame drawn over the picture)
  @override
  void didChangeAppLifecycleState(AppLifecycleState st) {
    if (st == AppLifecycleState.inactive || st == AppLifecycleState.paused) {
      if (_bgDone) return;
      _bgDone = true;
      _wasPlayingBg = _playing || _wasPlaying && _scrubbing;
      _holdT?.cancel();
      _hTimer?.cancel();
      _drift?.cancel();
      _singleT?.cancel();
      _ptrs.clear();
      _pp.clear();
      _pinching = false;
      _picPinch = false;
      _hold2 = false;
      _hSeek = false;
      _drag = false;
      _tapDown = null;
      _scrubbing = false;
      _av.invokeMethod('rate', {'r': 1.0}).catchError((e) {});
      _av.invokeMethod('scrubEnd', {'t': _pos.value, 'resume': false}).catchError((e) {});
      _resetZoom();
      if (mounted) setState(() {
        _dragP = 0;
        _flash = '';
      });
    } else if (st == AppLifecycleState.resumed) {
      if (!_bgDone) return;
      _bgDone = false;
      _av.invokeMethod('reattach', {'play': _wasPlayingBg}).catchError((e) {});
      _polledAt = DateTime.now().millisecondsSinceEpoch;
      _tick();
    }
  }

  bool _bgDone = false;
  double _resume = 0;

  Future<void> _tick() async {
    if (_scrubbing) return;
    try {
      final m = await _av.invokeMethod<Map<Object?, Object?>>('state');
      if (m == null || !mounted || _scrubbing) return;
      final dur = (m['dur'] as num).toDouble();
      var changed = false;
      if (dur > 1 && (dur - _dur).abs() > 0.5) {
        _dur = dur;
        changed = true;
      }
      final vw = ((m['w'] ?? 0) as num).toDouble(), vh = ((m['h'] ?? 0) as num).toDouble();
      if (vw != _vw || vh != _vh) {
        _vw = vw;
        _vh = vh;
        changed = true;
      }
      final playing = m['playing'] == true, ready = m['ready'] == true;
      if (playing != _playing || ready != _ready) {
        _playing = playing;
        _ready = ready;
        changed = true;
      }
      final diag = 'main=${m['mst']} ${m['merr']} scrub=${m['sst']} ${m['serr']} rfd=${m['rfd']} tcs=${m['tcs']} why=${m['why']} keep=${m['keep']} nud=${m['nud']} lay=${m['lay']} host=${m['hb']} layer=${m['lb']}';
      if (diag != _lastDiag) {
        _lastDiag = diag;
        _log(diag);
      }
      if (m['failed'] == true && _error == null) {
        _error = 'This video could not be played.';
        changed = true;
      }
      _pos.value = (m['pos'] as num).toDouble();
      _polledPos = _pos.value;
      _polledAt = DateTime.now().millisecondsSinceEpoch;
      if (changed) setState(() {});
    } catch (_) {}
  }

  Future<void> _saveRes() async {
    if (_scrubbing || !_ready) return;
    if (_direct) {
      try {
        final prefs = await SharedPreferences.getInstance();
        final p = _pos.value;
        await prefs.setInt(_prefKey, (_dur > 0 && p > _dur * 0.95) ? 0 : (p * 1000).round());
      } catch (_) {}
      return;
    }
    try {
      await http.post(Uri.parse('$kViceFinderBase/api/video/${widget.id}/pos'), headers: {'Content-Type': 'application/json'}, body: jsonEncode({'pos': _pos.value}));
    } catch (_) {}
  }

  // 60 times a second: the cursor glides (between the 80 ms position reports), and the window glides
  // along only when the cursor gets near the left or right edge
  void _frame() {
    if (_scrubbing != _hideCtl) {
      _hideCtl = _scrubbing;
      if (mounted) setState(() {});
    }
    double d;
    final now = DateTime.now().millisecondsSinceEpoch;
    if (_scrubbing || !_playing) {
      d = _pos.value;
    } else {
      d = (_polledPos + (now - _polledAt) / 1000.0).clamp(0, _dur).toDouble();
    }
    final L = math.min(_viewLen, _dur);
    var a = _a.value;
    // the pointer sits about a fifth in from the left, so there is room ahead of it
    var target = d - L * 0.22;
    target = target.clamp(0, math.max(0, _dur - L)).toDouble();
    if ((target - a).abs() > 0.002) a += (target - a) * (_scrubbing ? 1.0 : 0.2);
    a = a.clamp(0, math.max(0, _dur - L)).toDouble();
    if (_disp.value != d) _disp.value = d;
    if (_a.value != a) _a.value = a;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _dub?.dispose();
    _anim?.cancel();
    _poll?.cancel();
    _drift?.cancel();
    _save?.cancel();
    _refT?.cancel();
    _scrubProbe?.cancel();
    _singleT?.cancel();
    _flashT?.cancel();
    _hTimer?.cancel();
    if (_cur == this) _cur = null;
    _mc.dispose();
    _saveRes();
    _av.invokeMethod('close');
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
    super.dispose();
  }

  // ---- seeking while scrubbing: one at a time, always toward the newest wanted spot
  void _scrubSeek(double t) {
    _want = t.clamp(0, _dur).toDouble();
    if (_seeking) return;
    _runSeek();
  }

  Future<void> _runSeek() async {
    _seeking = true;
    while (_want != null) {
      final w = _want!;
      _want = null;
      try {
        await _av.invokeMethod('scrubSeek', {'t': w});
      } catch (_) {}
    }
    _seeking = false;
  }

  Future<void> _exactSeek(double t) async {
    _pos.value = t.clamp(0, _dur).toDouble();
    try {
      await _av.invokeMethod('seek', {'t': _pos.value, 'fast': false});
    } catch (_) {}
  }

  // ---- timeline scrubbing: slow = fine, fast = coarse; dragging right goes backward (you grab the timeline)
  static const bool _coast = false; // true = keeps scrolling while the finger rests off-centre (old behaviour)
  static double _gain(double v) => math.min(5.0, 0.7 + 3.2 * math.pow(v / 0.9, 1.25).toDouble());

  Future<void> _beginMove() async {
    if (_moved) return;
    _moved = true;
    try {
      final ok = await _av.invokeMethod<bool>('scrubBegin');
      if (!_loggedBegin) {
        _loggedBegin = true;
        _log('scrubBegin ok=$ok hasScrub=$_hasScrub');
      }
    } catch (e) {
      _log('scrubBegin error $e');
    }
  }
  bool _loggedBegin = false;
  int _dbgMv = 0;
  final Map<int, Offset> _pp = {};
  bool _picPinch = false, _hold2 = false, _hSeek = false, _heldLong = false;
  double _hBase = 0, _hX0 = 0;
  Timer? _holdT;
  double _picD0 = 1, _picLen0 = 300;
  String _lastDiag = '';

  void _down(PointerDownEvent e) {
    _log('touch timeline down x=${e.localPosition.dx.round()}');
    _ptrs[e.pointer] = e.localPosition.dx;
    if (_ptrs.length >= 2) {
      _pinching = true;
      _drift?.cancel();
      final xs = _ptrs.values.toList();
      _pinchD0 = (xs[0] - xs[1]).abs().clamp(30, 2000).toDouble();
      _pinchLen0 = _viewLen;
      return;
    }
    _x0 = _lastX = e.localPosition.dx;
    _v = 0;
    _lastMs = _lastMoveMs = _downMs = DateTime.now().millisecondsSinceEpoch;
    _moved = false;
    _scrubbing = true;
    _wasPlaying = _playing;
    _tlDirect = true;
    _tlJog = false;
    _tlHoldT?.cancel();
    _tlHoldT = Timer(const Duration(milliseconds: 350), () {
      if (false) {
        _tlDirect = true;
        HapticFeedback.selectionClick();
        if (mounted) setState(() => _flash = 'jump mode');
      }
    });
    _drift?.cancel();
    var last = DateTime.now().millisecondsSinceEpoch;
    _drift = Timer.periodic(const Duration(milliseconds: 33), (_) {
      if (!_scrubbing || _pinching) return;
      final now = DateTime.now().millisecondsSinceEpoch;
      final dt = math.min(0.1, (now - last) / 1000.0);
      last = now;
      // finger resting (held, or paused after a drag) off the middle: keeps scrolling, faster the further out
      if (!_coast || now - _lastMoveMs < 150 || (!_moved && now - _downMs < 280)) return;
      final off = _lastX - _x0;
      final mag = off.abs() - 36;
      if (mag <= 0) return;
      _beginMove();
      final sp = math.min(_viewLen * 0.3, mag / (_w / 2) * _viewLen * 0.25);
      _pos.value = (_pos.value + off.sign * sp * dt).clamp(0, _dur).toDouble();
      _scrubSeek(_pos.value);
    });
  }

  void _move(PointerMoveEvent e, double w) {
    _ptrs[e.pointer] = e.localPosition.dx;
    if (_pinching) {
      if (_ptrs.length >= 2) {
        final xs = _ptrs.values.toList();
        final d = (xs[0] - xs[1]).abs().clamp(30, 2000).toDouble();
        if (_dbgMv++ % 10 == 0) _log('pinch d=${d.round()} len=${_viewLen.round()}');
        setState(() => _viewLen = (_pinchLen0 * _pinchD0 / d).clamp(math.min(15, _dur), _dur).toDouble());
      }
      return;
    }
    final x = e.localPosition.dx;
    if (!_moved && (x - _x0).abs() < 3) return;
    _beginMove();
    if (!_tlDirect) {
      _tlHoldT?.cancel();
      final nj = DateTime.now().millisecondsSinceEpoch;
      if (!_tlJog) {
        _tlJog = true;
        _hSeek = true;
        _jogBase = 0;
        _skimming = false;
        _hVel = 0;
        _hLast = x;
        _hLastMs = nj;
        _hTimer?.cancel();
        _hTimer = Timer.periodic(const Duration(milliseconds: 33), (_) => _hTick());
      }
      _hVel = _hVel * 0.55 + ((x - _hLast) / math.max(8, nj - _hLastMs) * 1000) * 0.45;
      _hLast = x;
      _hLastMs = nj;
      _lastX = x;
      _lastMs = _lastMoveMs = nj;
      return;
    }
    if (_dbgMv++ % 15 == 0) _log('drag move x=${x.round()} pos=${_pos.value.round()} moved=$_moved scrubbing=$_scrubbing');
    final now = DateTime.now().millisecondsSinceEpoch;
    final dtm = math.max(8, now - _lastMs);
    final sp = (x - _lastX).abs() / dtm;
    _v = _v == 0 ? sp : _v * 0.55 + sp * 0.45;
    final dt = -(x - _lastX) / w * math.min(_viewLen, _dur);
    _lastX = x;
    _lastMs = _lastMoveMs = now;
    _pos.value = (_pos.value + dt).clamp(0, _dur).toDouble();
    _scrubSeek(_pos.value);
  }

  Future<void> _up(PointerUpEvent e, double w) async {
    _ptrs.remove(e.pointer);
    if (_pinching) {
      if (_ptrs.isEmpty) _pinching = false;
      _scrubbing = false;
      _drift?.cancel();
      return;
    }
    _drift?.cancel();
    _tlHoldT?.cancel();
    if (_tlJog) {
      _tlJog = false;
      _hSeek = false;
      _hTimer?.cancel();
      _skimming = false;
    }
    _tlDirect = false;
    if (!_moved) {
      // tap on the timeline: go straight there
      final t = (_a.value + e.localPosition.dx / w * math.min(_viewLen, _dur)).clamp(0, _dur).toDouble();
      _pos.value = t;
      await _exactSeek(t);
      _scrubbing = false;
      return;
    }
    while (_seeking) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    try {
      await _av.invokeMethod('scrubEnd', {'t': _pos.value, 'resume': _wasPlaying});
    } catch (_) {}
    _scrubbing = false;
  }

  // ---- the picture: one tap = show / hide the controls; double tap in the middle = play / pause;
  // double tap on the left / right third = back / forward 5 s (every extra tap adds 5 s more)
  int _zone = 0;
  void _videoUp(PointerUpEvent e, double w) {
    final d = _tapDown;
    _tapDown = null;
    if (d == null) return;
    final now = DateTime.now().millisecondsSinceEpoch;
    final mv = e.localPosition - d;
    _log('touch picture dx=${mv.dx.round()} dy=${mv.dy.round()} ms=${now - _tapDownMs}');
    if (mv.dy.abs() > 80 && mv.dy.abs() > mv.dx.abs() * 1.2 && now - _tapDownMs < 900) {
      // swipe up = fullscreen on; swipe down = leave the video (keeps playing in a corner over the list)
      HapticFeedback.selectionClick();
      if (mv.dy > 0) {
        if (_fs) {
          _exitFs();
        } else if (!_info && !_direct) {
          _infoOn();
        } else {
          _goMini();
        }
      } else if (_info) {
        _infoOff();
      }
      return;
    }
    if (mv.distance > 14 || now - _tapDownMs > 350) return;
    final x = e.localPosition.dx;
    final zone = x < w / 3 ? -1 : (x > w * 2 / 3 ? 1 : 0);
    if (now - _lastTapMs < 450) {
      _lastTapMs = now;
      _singleT?.cancel();
      if (zone == 0) {
        if (_zone == 0 && _skipAcc == 0) {
          _log('double tap middle -> ${_playing ? 'pause' : 'play'}');
          _av.invokeMethod(_playing ? 'pause' : 'play');
          _lastTapMs = 0; // done; the next tap starts fresh
        }
      } else {
        _zone = zone;
        _skip(zone * 5.0);
      }
      return;
    }
    _lastTapMs = now;
    _zone = 0;
    _singleT?.cancel();
    _singleT = Timer(const Duration(milliseconds: 300), () {
      if (mounted) setState(() => _ui = !_ui);
    });
  }

  double _skipAcc = 0;
  void _skip(double s) {
    _skipAcc += s;
    final t = (_pos.value + s).clamp(0, _dur).toDouble();
    _pos.value = t;
    final sw = Stopwatch()..start();
    _av.invokeMethod('seek', {'t': t, 'fast': false}).then((r) => _log('skip ${s > 0 ? '+' : '-'}5 -> t=${t.round()} result=$r in ${sw.elapsedMilliseconds}ms')).catchError((e) {
      _log('skip error $e');
    });
    setState(() => _flash = '${_skipAcc > 0 ? '+' : '−'}${_skipAcc.abs().round()} s');
    _flashT?.cancel();
    _flashT = Timer(const Duration(milliseconds: 900), () {
      _skipAcc = 0;
      _zone = 0;
      if (mounted) setState(() => _flash = '');
    });
  }

  // ---- category searches
  // the tags you switched on stay on for the next video (saved on the phone)
  static List<String> _savedTags = [];
  static bool _savedLoaded = false;
  Future<void> _saveTags() async {
    try {
      _savedTags = _on.toList();
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList('vice_tags_on', _savedTags);
    } catch (_) {}
  }

  Future<void> _restoreTags() async {
    if (_direct) return;
    try {
      if (!_savedLoaded) {
        final prefs = await SharedPreferences.getInstance();
        _savedTags = prefs.getStringList('vice_tags_on') ?? [];
        _savedLoaded = true;
      }
      for (final k in _savedTags) {
        if (!mounted) return;
        if (cats.any((c) => c.$1 == k) && !_on.contains(k)) await _toggle(k, save: false);
      }
    } catch (_) {}
  }

  // a video that is still being read: remember how far the search covers, and re-run the switched-on tags now and then
  double _covered = 0;
  Timer? _refT;
  Future<void> _refreshTags() async {
    if (!mounted || _direct || _on.isEmpty || _covered <= 0 || _dur <= 0 || _covered >= _dur - 15) return;
    for (final k in _on.toList()) {
      try {
        final r = jsonDecode((await http.get(Uri.parse('$kViceFinderBase/api/video/${widget.id}/search?q=$k&smart=0')).timeout(const Duration(seconds: 60))).body) as Map<String, dynamic>;
        final res = (r['results'] as List).cast<Map<String, dynamic>>();
        if (res.isEmpty || !mounted || !_on.contains(k)) continue;
        _hits[k] = (res.first['segments'] as List).map((x) => _Hit(((x['s'] ?? 0) as num).toDouble(), x['weak'] == true)).toList();
        _covered = ((res.first['covered'] ?? _covered) as num).toDouble();
      } catch (_) {}
    }
    if (mounted) setState(() {});
  }

  Future<void> _toggle(String k, {bool save = true}) async {
    if (_on.contains(k)) {
      setState(() {
        _on.remove(k);
        _hits.remove(k);
      });
      if (save) _saveTags();
      return;
    }
    setState(() {
      _on.add(k);
      _busy.add(k);
    });
    if (save) _saveTags();
    try {
      final r = jsonDecode((await http.get(Uri.parse('$kViceFinderBase/api/video/${widget.id}/search?q=$k&smart=0')).timeout(const Duration(seconds: 60))).body) as Map<String, dynamic>;
      final res = (r['results'] as List).cast<Map<String, dynamic>>();
      final segs = res.isEmpty ? <dynamic>[] : (res.first['segments'] as List);
      if (res.isNotEmpty) _covered = ((res.first['covered'] ?? 0) as num).toDouble();
      _hits[k] = segs.map((s) => _Hit(((s['s'] ?? 0) as num).toDouble(), s['weak'] == true)).toList();
      _log('tag $k -> ${_hits[k]!.length} moments');
    } catch (e) {
      _log('tag $k FAILED $e');
      _on.remove(k);
    }
    _busy.remove(k);
    if (mounted) setState(() {});
  }

  List<double> get _allHits => ([for (final l in _hits.values) ...l.map((h) => h.t), for (final p in _pins) p.t]..sort());

  // pin / un-pin the moment you are at (a pin within 2 s of here is removed instead)
  Future<void> _togglePin() async {
    if (_direct) return;
    final t = (_pos.value * 10).round() / 10;
    final near = _pins.where((p) => (p.t - t).abs() < 2).toList();
    try {
      if (near.isNotEmpty) {
        for (final p in near) {
          await http.delete(Uri.parse('$kViceFinderBase/api/video/${widget.id}/pins/${p.id}')).timeout(const Duration(seconds: 10));
        }
        _pins.removeWhere((p) => near.contains(p));
        setState(() => _flash = 'Pin removed');
      } else {
        final r = jsonDecode((await http.post(Uri.parse('$kViceFinderBase/api/video/${widget.id}/pin'), headers: {'Content-Type': 'application/json'}, body: jsonEncode({'t': t})).timeout(const Duration(seconds: 10))).body) as Map<String, dynamic>;
        _pins.add((id: ((r['id'] ?? 0) as num).toInt(), t: ((r['t'] ?? t) as num).toDouble()));
        setState(() => _flash = 'Pinned ${fmt(t)}');
      }
      HapticFeedback.mediumImpact();
    } catch (e) {
      setState(() => _flash = 'Pin not saved');
    }
    _flashT?.cancel();
    _flashT = Timer(const Duration(milliseconds: 1400), () {
      if (mounted) setState(() => _flash = '');
    });
  }

  void _jump(int dir) {
    final t = _pos.value;
    double? target;
    for (final x in _allHits) {
      if (dir > 0 && x > t + 2.5) {
        target = x;
        break;
      }
      if (dir < 0 && x < t - 2.5) target = x;
    }
    if (target != null) _exactSeek(target);
  }

  bool _orInit = false;
  final Set<String> _busy = {};

  static String fmt(double s) {
    final t = s.isNaN ? 0 : s.floor();
    final h = t ~/ 3600, m = (t % 3600) ~/ 60, x = t % 60;
    final mm = h > 0 ? m.toString().padLeft(2, '0') : '$m';
    return '${h > 0 ? '$h:' : ''}$mm:${x.toString().padLeft(2, '0')}';
  }

  Widget _qb(String label, VoidCallback f) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            HapticFeedback.mediumImpact();
            f();
          },
          child: Container(
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            alignment: Alignment.center,
            decoration: BoxDecoration(color: const Color(0xFFE8864A), borderRadius: BorderRadius.circular(22)),
            child: Text(label, style: const TextStyle(color: Color(0xFF16110D), fontWeight: FontWeight.w700, fontSize: 16)),
          ),
        ),
      );

  Widget _queueRow() => Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        _qb('‹ Back', () => widget.onPrevVideo?.call()),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: Text(widget.queueLabel ?? '', style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600))),
        _qb('Next ›', () => widget.onNextVideo?.call()),
      ]);

  Widget _ib(IconData i, VoidCallback f) => IconButton(
        color: Colors.white,
        icon: Icon(i, size: 24),
        onPressed: () {
          HapticFeedback.selectionClick();
          f();
        },
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(minWidth: 48, minHeight: 34),
      );

  Color _tagColor(String k) {
    if (_hits[k] == null) return const Color(0xFFE8864A);
    var i = 0;
    for (final (c, _) in cats) {
      if (c == k) break;
      if (_hits[c] != null) i++;
    }
    return colors[i % colors.length];
  }

  Widget _cat(String k, String l) {
    final on = _on.contains(k);
    final busy = _busy.contains(k);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        HapticFeedback.selectionClick();
        _log('tag tap $k on=${_on.contains(k)}');
        _toggle(k);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        curve: Curves.easeOut,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: on ? _tagColor(k) : const Color(0x44FFFFFF)),
          color: on ? _tagColor(k).withValues(alpha: 0.85) : const Color(0x00000000),
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          if (busy) const Padding(padding: EdgeInsets.only(right: 6), child: SizedBox(width: 11, height: 11, child: CircularProgressIndicator(strokeWidth: 1.8, color: Colors.white))),
          Text(l, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: on ? const Color(0xFF16110D) : Colors.white)),
        ]),
      ),
    );
  }

  Widget _detailTimeline(bool land) {
    return LayoutBuilder(builder: (ctx, box) {
      final w = box.maxWidth;
      _w = w;
      return Listener(
        behavior: HitTestBehavior.opaque,
        onPointerDown: _down,
        onPointerMove: (e) => _move(e, w),
        onPointerUp: (e) => _up(e, w),
        onPointerCancel: (e) {
          _ptrs.remove(e.pointer);
          _scrubbing = false;
          _pinching = false;
          _drift?.cancel();
          _av.invokeMethod('scrubEnd', {'t': _pos.value, 'resume': _wasPlaying});
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: SizedBox(
            height: land ? 28 : 36,
            width: w,
            child: AnimatedBuilder(
              animation: Listenable.merge([_disp, _a]),
              builder: (_, __) => CustomPaint(
                painter: _TimelinePainter(
                  pos: _disp.value,
                  start: _a.value,
                  dur: _dur,
                  len: _viewLen,
                  hits: {for (final e in _hits.entries) e.key: e.value},
                  pins: land ? const <double>[] : [for (final p in _pins) p.t],
                  order: [for (final (k, _) in cats) k],
                ),
              ),
            ),
          ),
        ),
      );
    });
  }

  // thin strip for the whole video: tap or drag = jump there; the box shows where the zoomed timeline is
  Widget _overview() {
    return LayoutBuilder(builder: (ctx, box) {
      final w = box.maxWidth;
      void jump(double x, {bool exact = false}) {
        final t = (x / w * _dur).clamp(0, _dur).toDouble();
        _pos.value = t;
        if (exact) {
          _exactSeek(t).then((_) => _scrubbing = false);
        } else {
          _ovSeek(t);
        }
      }

      return Listener(
        behavior: HitTestBehavior.opaque,
        onPointerDown: (e) {
          _scrubbing = true;
          jump(e.localPosition.dx);
        },
        onPointerMove: (e) => jump(e.localPosition.dx),
        onPointerUp: (e) => jump(e.localPosition.dx, exact: true),
        onPointerCancel: (e) => _scrubbing = false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: SizedBox(
            height: 20,
            width: w,
            child: AnimatedBuilder(
              animation: Listenable.merge([_disp, _a]),
              builder: (_, __) => CustomPaint(
                painter: _OverviewPainter(pos: _disp.value, start: _a.value, len: _viewLen, dur: _dur, hits: {for (final e in _hits.entries) e.key: e.value}, pins: [for (final p in _pins) p.t], order: [for (final (k, _) in cats) k]),
              ),
            ),
          ),
        )),
      );
    });
  }

  // the small player in the corner: tap = open, drag = move, flick down = close
  Widget _miniLayer() {
    final sz = MediaQuery.of(context).size;
    final pad = MediaQuery.of(context).padding;
    Widget btn(IconData i, VoidCallback f) => GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: f,
          child: Container(width: 28, height: 28, decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle), child: Icon(i, size: 17, color: Colors.white)),
        );
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _expand,
      onPanUpdate: (d) {
        final r = _miniRect(sz, pad);
        setState(() {
          _mx = (r.left + d.delta.dx).clamp(0.0, sz.width - r.width).toDouble();
          _my = (r.top + d.delta.dy).clamp(pad.top, sz.height - r.height - pad.bottom).toDouble();
        });
      },
      onPanEnd: (d) {
        final r = _miniRect(sz, pad);
        if (d.velocity.pixelsPerSecond.dy > 1200 && r.top > sz.height * 0.45) {
          widget.onClose(_pos.value);
          return;
        }
        setState(() {
          _mx = r.center.dx < sz.width / 2 ? 10 : sz.width - r.width - 10;
          _my = r.top;
        });
      },
      child: Stack(children: [
        Positioned(top: 3, right: 3, child: btn(Icons.close, () => widget.onClose(_pos.value))),
        Positioned(left: 3, bottom: 3, child: btn(_playing ? Icons.pause : Icons.play_arrow, () {
          setState(() => _playing = !_playing);
          _av.invokeMethod(_playing ? 'play' : 'pause');
        })),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    // no fullscreen button: sideways = fullscreen (status bar hidden), upright = the same full-bleed picture
    final land = !_mini && MediaQuery.of(context).orientation == Orientation.landscape;
    if (!_orInit || land != _fs) {
      _orInit = true;
      _fs = land;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _applyOrient(land);
        _filled = false;
        _resetZoom();
      });
    }
    final infoOn = _info && !land && !_mini;
    final timeText = ValueListenableBuilder<double>(
      valueListenable: _pos,
      builder: (_, p, __) => Text(
        _flash.isNotEmpty ? _flash : '${fmt(p)} / ${fmt(_dur)}',
        textAlign: TextAlign.center,
        style: TextStyle(color: _flash.isNotEmpty ? const Color(0xFFE8864A) : Colors.white70, fontSize: 12.5, fontWeight: _flash.isNotEmpty ? FontWeight.w700 : FontWeight.w400),
      ),
    );
    final floatRow = Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      _ib(Icons.skip_previous_rounded, () => _jump(-1)),
      const SizedBox(width: 18),
      _ib(_playing ? Icons.pause_circle_filled : Icons.play_circle_filled, () {
        setState(() => _playing = !_playing);
        _av.invokeMethod(_playing ? 'play' : 'pause');
      }),
      const SizedBox(width: 18),
      _ib(Icons.skip_next_rounded, () => _jump(1)),
      if (!_direct) const SizedBox(width: 18),
      if (!_direct) _ib(Icons.push_pin_outlined, _togglePin),
      if (_dub != null) ...[const SizedBox(width: 18), _dub!.button(context)],
    ]);
    final buttonsRow = Row(children: [
      if (!land) _ib(_playing ? Icons.pause : Icons.play_arrow, () {
        setState(() => _playing = !_playing);
        _av.invokeMethod(_playing ? 'play' : 'pause');
      }),
      if (_dub != null) _dub!.button(context),
      _ib(Icons.skip_previous_rounded, () => _jump(-1)),
      Expanded(
        child: ValueListenableBuilder<double>(
          valueListenable: _pos,
          builder: (_, p, __) => Text(
            _flash.isNotEmpty ? _flash : '${fmt(p)} / ${fmt(_dur)}',
            textAlign: TextAlign.center,
            style: TextStyle(color: _flash.isNotEmpty ? const Color(0xFFE8864A) : Colors.white70, fontSize: 13, fontWeight: _flash.isNotEmpty ? FontWeight.w700 : FontWeight.w400, fontFeatures: const [FontFeature.tabularFigures()]),
          ),
        ),
      ),
      _ib(Icons.skip_next_rounded, () => _jump(1)),
      if (!_direct && !land) _ib(Icons.push_pin_outlined, _togglePin),
      if (land) _ib(_filled ? Icons.fit_screen : Icons.zoom_out_map, _toggleFill),
      if (land) _ib(Icons.fullscreen_exit, _exitFs),
    ]);
    final overlay = Column(
      children: [
        // top bar (hidden when sideways, or while scrubbing)
        if (!land) AnimatedOpacity(opacity: _hideCtl ? 0 : 1, duration: const Duration(milliseconds: 120), child: Container(
          padding: EdgeInsets.fromLTRB(4, MediaQuery.of(context).padding.top + 2, 12, 14),
          decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xCC000000), Color(0x00000000)])),
          child: Row(children: [
            IconButton(color: Colors.white, icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => widget.onClose(_pos.value)),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(_title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                if (_sub.isNotEmpty) Text(_sub, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFFE8864A), fontSize: 12.5, fontWeight: FontWeight.w600)),
              ]),
            ),
          ]),
        )),
        const Spacer(),
        // bottom panel: searches, buttons, timeline (full screen only; the info view has them under the picture)
        if (!infoOn) Container(
          padding: EdgeInsets.fromLTRB(land ? 24 : 12, land ? 10 : 12, land ? 24 : 12, math.max(MediaQuery.of(context).padding.bottom, 21) + (land ? 14 : 18)),
          decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0x00000000), Color(0x99000000)])),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            // upright: the two timelines first (whole-video strip, then the zoomable one), then buttons, then searches
            if (!land) _overview(),
            if (!land) const SizedBox(height: 6),
            if (!land) _detailTimeline(land),
            if (land && widget.onNextVideo != null) _queueRow(),
            if (land) buttonsRow,
            if (land) _detailTimeline(land),
            // upright: only the timelines + a floating back / play / next row (hidden while you scrub, so only the timeline stays)
            if (!land) AnimatedOpacity(
              opacity: _hideCtl ? 0 : 1,
              duration: const Duration(milliseconds: 120),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const SizedBox(height: 4),
                timeText,
                floatRow,
                if (widget.onNextVideo != null) ...[const SizedBox(height: 6), _queueRow()],
              ]),
            ),
          ]),
        ),
      ],
    );

    final content = Material(
      color: Colors.black.withOpacity(1 - _dragP),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // the picture: Apple's player layer inside a real platform view, so our controls can sit on top of it
          const Positioned.fill(child: IgnorePointer(child: UiKitView(viewType: 'vice/avview'))),
          // taps on the picture: one = show / hide the controls, double = play / pause or skip 5 s (by third of the screen)
          Positioned.fill(
            child: _mini ? _miniLayer() : LayoutBuilder(builder: (ctx, box) {
              final w = box.maxWidth;
              final scr = MediaQuery.of(context).size;
              _bw = scr.width;
              _bh = scr.height;
              return Listener(
                behavior: HitTestBehavior.opaque,
                onPointerDown: (e) {
                  _pp[e.pointer] = e.localPosition;
                  if (_pp.length >= 2) {
                    if (_drag) {
                      _drag = false;
                      _xf(1, 0, 0, d: 0.15);
                      setState(() => _dragP = 0);
                    }
                    _picPinch = true;
                    _tapDown = null;
                    _singleT?.cancel();
                    _holdT?.cancel();
                    _picD0 = ((_pp.values.first - _pp.values.last).distance).clamp(30, 3000).toDouble();
                    _picLen0 = _viewLen;
                    _zs0 = _zs;
                    _zt0 = Offset(_ztx, _zty);
                    _zm0 = (_pp.values.first + _pp.values.last) / 2;
                    return;
                  }
                  _tapDown = e.localPosition;
                  _tapDownMs = DateTime.now().millisecondsSinceEpoch;
                  _holdT?.cancel();
                  _heldLong = false;
                  _holdT = Timer(const Duration(milliseconds: 250), () {
                    if (_tapDown != null && !_picPinch) _heldLong = true;
                    if (_tapDown != null && !_picPinch && _playing && mounted) {
                      _hold2 = true;
                      _av.invokeMethod('rate', {'r': 2.0});
                      _log('hold -> 2x');
                      HapticFeedback.selectionClick();
                      setState(() => _flash = '2× speed');
                    }
                  });
                },
                onPointerMove: (e) {
                  _pp[e.pointer] = e.localPosition;
                  if (_tapDown != null && (e.localPosition - _tapDown!).distance > 24 && !_hold2) _holdT?.cancel();
                  if (_picPinch && _pp.length >= 2) {
                    final d = ((_pp.values.first - _pp.values.last).distance).clamp(30, 3000).toDouble();
                    final m = (_pp.values.first + _pp.values.last) / 2;
                    final s2 = (_zs0 * d / _picD0).clamp(0.4, 8.0).toDouble();
                    final c = Offset(_bw / 2, _bh / 2);
                    final k = s2 / _zs0;
                    _zs = s2;
                    _ztx = (m.dx - c.dx) - k * (_zm0.dx - c.dx - _zt0.dx);
                    _zty = (m.dy - c.dy) - k * (_zm0.dy - c.dy - _zt0.dy);
                    if (_zs > 1) _clampPan();
                    _xf(_zs, _ztx, _zty);
                    if (_dbgMv++ % 10 == 0) _log('picture zoom ${_zs.toStringAsFixed(2)}');
                    return;
                  }
                  // hold (or just slide sideways) on the picture = slow seek: a full screen width is about 75 seconds
                  if (_pp.length == 1 && !_picPinch && _tapDown != null && (_zs <= 1.02 || _heldLong) && !_drag) {
                    final dd = e.localPosition - _tapDown!;
                    if (!_hSeek && dd.dx.abs() > 20 && dd.dx.abs() > dd.dy.abs() * 1.3) {
                      _hSeek = true;
                      _holdT?.cancel();
                      _singleT?.cancel();
                      _jogBase = _hold2 ? 2.0 : 0.0;
                      _hold2 = false;
                      _skimming = _jogBase > 0;
                      _scrubbing = true;
                      _wasPlaying = _playing;
                      _hBase = _pos.value;
                      _hX0 = e.localPosition.dx;
                      _hOff = 0;
                      _fv = 0;
                      _hVel = 0;
                      _hLast = e.localPosition.dx;
                      _hLastMs = DateTime.now().millisecondsSinceEpoch;
                      _hTimer?.cancel();
                      _hTimer = Timer.periodic(const Duration(milliseconds: 33), (_) => _hTick());
                      if (_jogBase == 0) _av.invokeMethod('scrubBegin');
                      HapticFeedback.selectionClick();
                    }
                    if (_hSeek) {
                      final x = e.localPosition.dx, nowMs = DateTime.now().millisecondsSinceEpoch;
                      _hOff = x - _hX0;
                      _fv = _fv * 0.6 + ((x - _hLast).abs() / math.max(8, nowMs - _hLastMs)) * 0.4;
                      _hVel = _hVel * 0.55 + ((x - _hLast) / math.max(8, nowMs - _hLastMs) * 1000) * 0.45;
                      _hLast = x;
                      _hLastMs = nowMs;
                      return;
                    }
                  }
                  if (_pp.length == 1 && !_hold2 && !_picPinch && _tapDown != null) {
                    if (_zs > 1.02) {
                      // zoomed in: one finger pans the picture
                      if ((e.localPosition - _tapDown!).distance > 10) {
                        _ztx += e.delta.dx;
                        _zty += e.delta.dy;
                        _clampPan();
                        _xf(_zs, _ztx, _zty);
                      }
                    } else {
                      final dd = e.localPosition - _tapDown!;
                      if (!_drag && dd.dy.abs() > 8 && dd.dy.abs() > dd.dx.abs() * 1.2) {
                        _drag = true;
                        _holdT?.cancel();
                        _singleT?.cancel();
                      }
                      if (_drag) {
                        _dragDy = dd.dy;
                        if (_fs) {
                          // sideways: nothing moves, a swipe down just leaves full screen
                        } else if (widget.onMinimize != null) {
                          _mc.value = (dd.dy / (_bh * 0.6)).clamp(0.0, 1.0).toDouble();
                        } else {
                          final down = dd.dy > 0;
                          final p = down ? (dd.dy / (_bh * 0.55)).clamp(0.0, 1.0).toDouble() : 0.0;
                          _xf(1 - 0.3 * p, down ? dd.dx * 0.8 : 0, down ? dd.dy : dd.dy * 0.3);
                          setState(() => _dragP = p);
                        }
                      }
                    }
                  }
                },
                onPointerCancel: (e) {
                  _pp.remove(e.pointer);
                  _holdT?.cancel();
                  if (_hSeek) {
                    _hSeek = false;
                    _hTimer?.cancel();
                    _scrubbing = false;
                    _av.invokeMethod('scrubEnd', {'t': _pos.value, 'resume': _wasPlaying});
                  }
                  if (_hold2) {
                    _hold2 = false;
                    _av.invokeMethod('rate', {'r': 1.0});
                    setState(() => _flash = '');
                  }
                  if (_pp.isEmpty) _picPinch = false;
                },
                onPointerUp: (e) async {
                  _pp.remove(e.pointer);
                  _holdT?.cancel();
                  if (_hSeek) {
                    _hSeek = false;
                    _hTimer?.cancel();
                    _tapDown = null;
                    while (_seeking) {
                      await Future<void>.delayed(const Duration(milliseconds: 10));
                    }
                    try {
                      await _av.invokeMethod('scrubEnd', {'t': _pos.value, 'resume': _wasPlaying});
                    } catch (_) {}
                    _scrubbing = false;
                    _flashT?.cancel();
                    _flashT = Timer(const Duration(milliseconds: 500), () {
                      if (mounted) setState(() => _flash = '');
                    });
                    return;
                  }
                  if (_hold2) {
                    _hold2 = false;
                    _tapDown = null;
                    _av.invokeMethod('rate', {'r': 1.0});
                    _log('hold released -> 1x');
                    setState(() => _flash = '');
                    return;
                  }
                  if (_picPinch) {
                    if (_pp.isEmpty) {
                      _picPinch = false;
                      // free-form: the picture stays exactly where you left it (only a tiny zoom snaps back to normal)
                      if ((_zs - 1).abs() < 0.05) {
                        _filled = false;
                        _resetZoom(animate: true);
                      } else {
                        _filled = false;
                        setState(() {});
                      }
                    }
                    return;
                  }
                  if (_drag) {
                    _dragEnd();
                    return;
                  }
                  if (_zs > 1.02 && _tapDown != null && (e.localPosition - _tapDown!).distance > 14) {
                    _tapDown = null;
                    return;
                  }
                  _videoUp(e, w);
                },
                child: Container(
                  color: Colors.transparent,
                  alignment: Alignment.center,
                  child: _error != null ? Padding(padding: const EdgeInsets.all(20), child: Text(_error!, style: const TextStyle(color: Colors.white70))) : null,
                ),
              );
            }),
          ),
          if (infoOn)
            Positioned(
              left: 0,
              right: 0,
              top: MediaQuery.of(context).padding.top + _infoVidH(),
              bottom: 0,
              child: Container(
                  color: const Color(0xFF0E0E10),
                  child: Column(children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 4, 12, 0),
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        _overview(),
                        const SizedBox(height: 2),
                        _detailTimeline(false),
                        const SizedBox(height: 4),
                        AnimatedOpacity(opacity: _hideCtl ? 0 : 1, duration: const Duration(milliseconds: 120), child: Column(mainAxisSize: MainAxisSize.min, children: [timeText, floatRow, if (widget.onNextVideo != null) _queueRow()])),
                      ]),
                    ),
                    Expanded(child: AnimatedOpacity(opacity: _hideCtl ? 0 : 1, duration: const Duration(milliseconds: 120), child: Padding(padding: const EdgeInsets.fromLTRB(16, 8, 16, 8), child: ListView(children: [
                    Text(_title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                    if (_sub.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 2), child: Text(_sub, style: const TextStyle(color: Color(0xFFE8864A), fontSize: 13, fontWeight: FontWeight.w600))),
                    const SizedBox(height: 14),
                    if (!_direct) Wrap(spacing: 8, runSpacing: 8, children: [
                      for (final (k, l) in cats) SizedBox(width: 108, height: 34, child: _cat(k, l)),
                    ]),
                    const SizedBox(height: 8),
                    if (!_direct) TextButton.icon(onPressed: _togglePin, icon: const Icon(Icons.push_pin_outlined, size: 18, color: Colors.white70), label: Text('Pin this moment (${_pins.length} pinned)', style: const TextStyle(color: Colors.white70))),
                    if (!_direct && _pins.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      const Text('Your pins', style: TextStyle(color: Colors.white54, fontSize: 12.5, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 6),
                      Wrap(spacing: 8, runSpacing: 8, children: [
                        for (final pn in _pins) ActionChip(backgroundColor: const Color(0x33FF5A5A), side: BorderSide.none, label: Text(fmt(pn.t), style: const TextStyle(color: Colors.white, fontSize: 13)), onPressed: () => _exactSeek(pn.t)),
                      ]),
                    ],
                    for (final (k, l) in cats) ...[
                      if (!_direct && (_hits[k] ?? const <_Hit>[]).isNotEmpty) ...[
                        const SizedBox(height: 14),
                        Text('$l  ·  ${_hits[k]!.length} moments', style: TextStyle(color: _tagColor(k), fontSize: 13.5, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 6),
                        Wrap(spacing: 8, runSpacing: 8, children: [
                          for (final h in _hits[k]!.take(80)) ActionChip(
                            backgroundColor: _tagColor(k).withValues(alpha: h.weak ? 0.12 : 0.30),
                            side: BorderSide(color: _tagColor(k).withValues(alpha: h.weak ? 0.45 : 1.0)),
                            label: Text(fmt(h.t), style: TextStyle(color: h.weak ? Colors.white54 : Colors.white, fontSize: 13)),
                            onPressed: () => _exactSeek(h.t),
                          ),
                        ]),
                      ],
                    ],
                    if (!_direct && _covered > 0 && _dur > 0 && _covered < _dur - 15) Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text('Search has only read up to ${fmt(_covered)} of ${fmt(_dur)} so far. It is still reading this video; the tags update on their own.', style: const TextStyle(color: Color(0xFFE8864A), fontSize: 13)),
                    ),
                    const SizedBox(height: 16),
                    const Text('Swipe the picture up for full screen, down to put it in the corner.', style: TextStyle(color: Colors.white38, fontSize: 12)),
                  ])))),
                  ]),
                ),
            ),
          Positioned.fill(
            child: IgnorePointer(
              ignoring: !_ui || _mini,
              child: AnimatedOpacity(opacity: (_ui && !_drag && !_mini) ? 1 : 0, duration: const Duration(milliseconds: 130), curve: Curves.easeOut, child: overlay),
            ),
          ),
          if (_dub != null && !_mini) Positioned.fill(child: _dub!.overlay()),
        ],
      ),
    );
    if (widget.onMinimize == null) return content;
    return AnimatedBuilder(
      animation: _mc,
      builder: (ctx, _) {
        final sz = MediaQuery.of(ctx).size;
        final pad = MediaQuery.of(ctx).padding;
        final t = _mc.value;
        final r = Rect.lerp(Offset.zero & sz, _miniRect(sz, pad), t)!;
        return Positioned.fromRect(rect: r, child: ClipRRect(borderRadius: BorderRadius.circular(14 * t), child: content));
      },
    );
  }
}

class _TimelinePainter extends CustomPainter {
  _TimelinePainter({required this.pos, required this.start, required this.dur, required this.len, required this.hits, required this.pins, required this.order});
  final double pos, start, dur, len;
  final List<double> pins;
  final Map<String, List<_Hit>> hits;
  final List<String> order;

  static double _step(double len, double w) {
    final target = len / (w / 90);
    for (final s in const [1, 2, 5, 10, 15, 30, 60, 120, 300, 600, 900, 1800, 3600, 7200]) {
      if (s >= target) return s.toDouble();
    }
    return 14400;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), Paint()..color = const Color(0x40000000));
    final L = math.min(len, dur);
    final a = start;
    double x(double t) => (t - a) / L * w;
    final st = _step(L, w);
    final tp = TextPainter(textDirection: TextDirection.ltr);
    final tick = Paint()..color = const Color(0x22FFFFFF);
    for (double t = (a / st).ceil() * st; t <= a + L; t += st) {
      final px = x(t);
      canvas.drawRect(Rect.fromLTWH(px, 11, 1, h - 11), tick);
      tp.text = TextSpan(text: _ViceNativePlayerState.fmt(t), style: const TextStyle(color: Color(0xAAFFFFFF), fontSize: 9.5));
      tp.layout();
      tp.paint(canvas, Offset(math.min(px + 3, w - tp.width - 2), 0));
    }
    var ci = 0;
    for (final k in order) {
      final l = hits[k];
      if (l == null) continue;
      final col = _ViceNativePlayerState.colors[ci++ % _ViceNativePlayerState.colors.length];
      for (final hit in l) {
        if (hit.t < a || hit.t > a + L) continue;
        final px = x(hit.t);
        final p = Paint()..color = col.withValues(alpha: hit.weak ? 0.45 : 1);
        canvas.drawRect(Rect.fromLTWH(px - 1, 15, 2, h - 17), p);
        canvas.drawCircle(Offset(px, 15), 3, p);
      }
    }
    final pinP = Paint()..color = const Color(0xFFFF5A5A);
    for (final t in pins) {
      if (t < a || t > a + L) continue;
      final px = x(t);
      canvas.drawRect(Rect.fromLTWH(px - 1.3, 10, 2.6, h - 10), pinP);
      canvas.drawCircle(Offset(px, 10), 4.5, pinP);
    }
    final cx = x(pos);
    canvas.drawRect(Rect.fromLTWH(cx - 1.2, 6, 2.4, h - 6), Paint()..color = Colors.white);
    final tri = Path()
      ..moveTo(cx - 5, 3)
      ..lineTo(cx + 5, 3)
      ..lineTo(cx, 9)
      ..close();
    canvas.drawPath(tri, Paint()..color = Colors.white);
    canvas.drawCircle(Offset(cx, h - 9), 6, Paint()..color = const Color(0xFFE8864A));
    canvas.drawCircle(Offset(cx, h - 9), 6, Paint()..style = PaintingStyle.stroke..strokeWidth = 1.8..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant _TimelinePainter o) => true;
}


class _OverviewPainter extends CustomPainter {
  _OverviewPainter({required this.pos, required this.start, required this.len, required this.dur, required this.hits, required this.pins, required this.order});
  final double pos, start, len, dur;
  final List<double> pins;
  final Map<String, List<_Hit>> hits;
  final List<String> order;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final d = dur <= 0 ? 1.0 : dur;
    double x(double t) => t / d * w;
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), Paint()..color = const Color(0x55000000));
    var ci = 0;
    for (final k in order) {
      final l = hits[k];
      if (l == null) continue;
      final col = _ViceNativePlayerState.colors[ci++ % _ViceNativePlayerState.colors.length];
      for (final hit in l) {
        canvas.drawRect(Rect.fromLTWH(x(hit.t) - 0.8, 3, 1.6, h - 6), Paint()..color = col.withValues(alpha: hit.weak ? 0.45 : 1));
      }
    }
    for (final t in pins) {
      canvas.drawRect(Rect.fromLTWH(x(t) - 1, 1, 2.2, h - 2), Paint()..color = const Color(0xFFFF5A5A));
    }
    final L = math.min(len, d);
    final box = Rect.fromLTWH(x(start), 1, math.max(4, x(start + L) - x(start)), h - 2);
    canvas.drawRect(box, Paint()..color = const Color(0x22FFFFFF));
    canvas.drawRect(box, Paint()..style = PaintingStyle.stroke..strokeWidth = 1.2..color = const Color(0xAAFFFFFF));
    final cx = x(pos);
    canvas.drawRect(Rect.fromLTWH(cx - 1.2, 0, 2.4, h), Paint()..color = const Color(0xFFE8864A));
  }

  @override
  bool shouldRepaint(covariant _OverviewPainter o) => true;
}
