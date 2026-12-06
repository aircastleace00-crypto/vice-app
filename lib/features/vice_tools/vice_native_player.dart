import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'vice_assistant.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'vice_browser_host.dart';
import 'vice_style.dart';
import 'vice_live_dub.dart';
import 'vice_creator_page.dart';
import 'vice_sr_page.dart';
import 'vice_videos_page.dart';

/// how fast dragging the lower timeline moves the video (1.0 = a full-width drag covers the whole visible stretch)
const double kTimelineDragSpeed = 0.5;
/// hold-and-slide on the picture: seconds of video for a slide across the whole screen width (the picture follows your finger 1:1)
const double kSwipeSeconds = 75;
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
  const ViceNativePlayer({super.key, this.id = '', this.url, this.title = '', this.start = 0, required this.onClose, this.onMinimize, this.queueLabel, this.onNextVideo, this.onPrevVideo, this.startMini = false});
  /// open straight in the corner (used when a tab's video comes back after swiping between Library and StreamRecorder)
  final bool startMini;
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

  /// true while a video is open at full size. The page behind blocks its edge-swipe "back" then, so swiping out of a video can not leave the page.
  static final ValueNotifier<bool> fullOpen = ValueNotifier<bool>(false);

  /// Shrinks the full-size video to the corner (what a swipe out of it should do). Returns false if there is none.
  static bool minimizeCurrent() {
    final c = _ViceNativePlayerState._cur;
    if (c == null || !c.mounted || c._mini) return false;
    c._goMini();
    return true;
  }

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
  // tells the pages behind whether a full-size video is open (after the frame, so no page rebuilds while building)
  static void _syncFull() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final c = _cur;
      ViceNativePlayer.fullOpen.value = c != null && c.mounted && !c._mini;
    });
  }
  static bool _expandIfSame(String id) {
    final c = _cur;
    if (c == null || !c.mounted || c.widget.id != id) return false;
    c._expand();
    return true;
  }

  static const cats = <(String, String)>[
    ('muscles', '💪 Muscles'),
    ('bulge', '🍆 Bulge'),
    ('flex', '🦾 Flex'),
  ];
  static const colors = <Color>[Color(0xFF5A28C0), Color(0xFFA3A3AF), Color(0xFFF1F1F4), Color(0xFF7A55D6), Color(0xFF6E6E7A), Color(0xFFC9B8F0)];

  String _title = '';
  String _sub = '';
  String _creator = '';
  static final Map<String, String> _avatars = {};   // streamer -> latest picture (we have no real profile pictures)
  String _indexNote = '';
  double _dur = 1;
  String? _error;
  bool _ready = false, _playing = false, _hasScrub = false;

  // timeline
  final ValueNotifier<double> _pos = ValueNotifier<double>(0); // real position (polled / scrubbed)
  final ValueNotifier<double> _disp = ValueNotifier<double>(0); // smooth position shown by the cursor (60 per second)
  final ValueNotifier<double> _a = ValueNotifier<double>(0); // start of the visible window; it only moves when the cursor nears an edge
  double _polledPos = 0;
  int _lastFrameMs = 0, _flingGen = 0;
  double _vs = 0; // signed finger speed on the timeline, px per ms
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
  // far jump: show the target + spinner, wait for the picture there (retry once) instead of snapping back
  double? _jumpT;
  int _jumpGen = 0;
  // scrub preview pictures (made on the server for the video being watched)
  Map<String, dynamic>? _thumbMeta;
  Timer? _thumbT;
  static const String _thumbBase = 'https://vice.tailc49f8c.ts.net:8448/vice-media/clipfind-out/_thumbs';
  bool _fs = false;
  bool _info = false, _hideCtl = false;
  String _flash = '';
  double _speed = 1.0; // user-chosen playback speed (the 2x hold goes back to this)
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
  // one-finger zoom: double-tap, keep the finger down on the 2nd tap and slide down = zoom in, up = zoom out
  bool _ozArm = false, _oz = false;
  double _ozY0 = 0, _ozS0 = 1, _ozTx0 = 0, _ozTy0 = 0;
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

  // two people side by side in one picture: stack them (or put them back). Found by itself while playing; this button overrules it.
  bool get _splitBtn => true;   // always there: the on/off switch for stacking (videos can hold two people side by side inside a tall picture)
  Future<void> _sendStackPref() async {
    try {
      final p = await SharedPreferences.getInstance();
      final on = p.getBool('vice_stack_on') ?? true;
      await _av.invokeMethod('split', {'mode': on ? 'auto' : 'off'});
    } catch (_) {}
  }

  void _toggleSplit() {
    HapticFeedback.selectionClick();
    final on = !_split;
    // one on/off switch, remembered for every video: on = stack side-by-side videos (found by itself), off = never stack
    SharedPreferences.getInstance().then((p) => p.setBool('vice_stack_on', on)).catchError((e) => false);
    _av.invokeMethod('split', {'mode': on ? 'on' : 'off'}).catchError((e) {});
    setState(() => _split = on);
  }

  void _clampPan() {
    final mx = (_zs - 1) * _bw / 2, my = (_zs - 1) * _bh / 2;
    _ztx = _ztx.clamp(-mx, mx).toDouble();
    _zty = _zty.clamp(-my, my).toDouble();
  }

  // ---- one player: full screen <-> corner player (the pull follows your finger), full-screen button, fill zoom
  late final AnimationController _mc = AnimationController(vsync: this, duration: const Duration(milliseconds: 240));
  bool _mini = false, _forceLand = false, _lockPortrait = false, _filled = false, _ovBusy = false, _split = false;
  double _vw = 0, _vh = 0, _mx = -1, _my = -1, _hOff = 0, _fv = 0, _hLast = 0;
  int _hLastMs = 0;
  Timer? _hTimer;

  // mini player docked above the bottom bar: sideways swipe dismisses, finger-following; spring back on release
  double _mdx = 0;
  late final AnimationController _dc = AnimationController.unbounded(vsync: this)..addListener(() { if (mounted) setState(() => _mdx = _dc.value); });
  static const double _dockH = 62;

  Rect _miniRect(Size sz, EdgeInsets pad) {
    final ar0 = (_vw > 0 && _vh > 0) ? (_vw / _vh).clamp(0.5, 1.9).toDouble() : 16 / 9;
    final dw = (_dockH * ar0).clamp(_dockH * 0.9, _dockH * 1.78).toDouble();
    return Rect.fromLTWH(0, sz.height - pad.bottom - _dockH, dw, _dockH);
  }

  Rect _miniRectFloating(Size sz, EdgeInsets pad) {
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
    if (widget.onMinimize != null) { _dragVy = 0; _springTo(0); }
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

  // lets go of the swipe at the speed the finger had (no fixed-length jump)
  void _springTo(double to) {
    final v = (_dragVy / (_bh * 0.6)).clamp(-6.0, 6.0).toDouble() * (to == 1 ? 1 : 1);
    _dragVy = 0;
    _mc.animateWith(SpringSimulation(SpringDescription.withDampingRatio(mass: 1, stiffness: 520, ratio: 1.0), _mc.value, to, v));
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
    _setSup(false);
    _mini = true;
    _lockPortrait = true;
    SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    Future<void>.delayed(const Duration(milliseconds: 500), () { if (mounted) _syncFull(); });   // keep the page behind blocked a moment so the end of the swipe cannot leave the page
    setState(() {});
    _springTo(1);
    widget.onMinimize!(_pos.value, _playing);
  }

  bool _supOn = false;
  void _setSup(bool on) {
    if (on == _supOn) return;
    _supOn = on;
    ViceBrowserHost.suppress(on);
  }

  void _expand() {
    _setSup(true);
    _mini = false;
    _syncFull();
    _lockPortrait = false;
    _forceLand = false;
    _ui = true;
    SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    setState(() {});
    _dragVy = 0; _springTo(0);
  }

  // side-to-side wheel (upright + filled): slide to move the cropped picture left / right
  Widget _panWheel() {
    final mx = (_zs - 1) * _bw / 2;
    final f = mx <= 0 ? 0.5 : (0.5 - _ztx / (2 * mx)).clamp(0.0, 1.0).toDouble();
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragUpdate: (d) {
        if (mx <= 0) return;
        _ztx = (_ztx + d.delta.dx * 2 * mx / math.max(120.0, _bw - 48)).clamp(-mx, mx).toDouble();
        _xf(_zs, _ztx, _zty);
        setState(() {});
      },
      child: Container(
        height: 38,
        margin: const EdgeInsets.only(bottom: 6),
        child: LayoutBuilder(builder: (c, bx) => Stack(alignment: Alignment.center, children: [
          Container(height: 6, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(3))),
          Positioned(left: f * (bx.maxWidth - 36), child: Container(width: 36, height: 26, decoration: BoxDecoration(color: const Color(0xFF5A28C0), borderRadius: BorderRadius.circular(13)), child: const Icon(Icons.swap_horiz, size: 18, color: Colors.white))),
        ])),
      ),
    );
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
    if (dy > 90 || (dy > 40 && quick) || (dy > 30 && _dragVy > 900)) {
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
      _springTo(0);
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
    if (widget.id.isNotEmpty) { ViceAssistant.videoId = widget.id; ViceAssistant.videoPos = () => _pos.value; }
    _refT = Timer.periodic(const Duration(seconds: 15), (_) => _refreshTags());
    _loadThumbMeta();
    _thumbT = Timer.periodic(const Duration(seconds: 20), (_) => _loadThumbMeta());
    if (widget.id.startsWith('sr') && widget.url == null) {
      _srT = Timer.periodic(const Duration(seconds: 4), (_) => _srPoll());
      Future<void>.delayed(const Duration(milliseconds: 600), _srPoll);
    }
    Future<void>.delayed(const Duration(milliseconds: 1200), _restoreTags);
    WidgetsBinding.instance.addObserver(this);
    _cur = this;
    _syncFull();
    if (widget.startMini && widget.onMinimize != null) {
      _mini = true;
      _lockPortrait = true;
      _mc.value = 1;
      SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
    } else {
      _setSup(true);
    }
    _init();
    // live translation is switched OFF everywhere (2026-11-25); the code stays in vice_live_dub.dart
    const String? dubId = null;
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
      _sendStackPref();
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
      final cr = '${info['creator'] ?? ''}';
      _creator = (cr == 'Unknown' || cr == 'Other') ? '' : cr;
      if (_creator.isNotEmpty) _loadAvatar(_creator);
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
      _lastPlayUrl = playbackUrl;
      _lastScrubUrl = scrubUrl;
      await _av.invokeMethod('open', {'url': playbackUrl, 'scrub': scrubUrl});
      _sendStackPref();
      _hasScrub = scrubUrl.isNotEmpty;
      if (playbackUrl.contains('/api/sr/live/')) { _checkOld(); } else if (widget.id.isNotEmpty) { _checkFix(); }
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
      _av.invokeMethod('rate', {'r': _speed}).catchError((e) {});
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
        // videos the server never measured start with length 0: the timeline window must follow the real length, or the scrubber draws nothing
        if (_dur <= 1 || _viewLen <= 1) _viewLen = math.min(300.0, dur);
        _dur = dur;
        changed = true;
      }
      var vw = ((m['w'] ?? 0) as num).toDouble(), vh = ((m['h'] ?? 0) as num).toDouble();
      // two people side by side: the native player draws them one above the other, so the picture is now tall (its size = the stacked size)
      final sp = m['split'] == true;
      if (sp) {
        vw = ((m['ew'] ?? vw) as num).toDouble();
        vh = ((m['eh'] ?? vh) as num).toDouble();
      }
      if (sp != _split) {
        _split = sp;
        changed = true;
        if (_filled || (_zs - 1).abs() > 0.03) { _filled = false; _zs = 1; _ztx = 0; _zty = 0; _xf(1, 0, 0); }
      }
      if (vw != _vw || vh != _vh) {
        _vw = vw;
        _vh = vh;
        changed = true;
      }
      final ct = (m['ct'] as num?)?.toInt() ?? -1, cb = (m['cb'] as num?)?.toInt() ?? -1;
      if (ct != _ambT || cb != _ambB) {
        if (_ambT < 0) _log('ambient colours ct=$ct cb=$cb');
        _ambT = ct;
        _ambB = cb;
        changed = true;
      }
      // sleek: after a few quiet seconds of playing, the controls fade out (tap the picture to bring them back)
      if (_ui && _playing && !_scrubbing && !_mini && !_info && !_drag && _pp.isEmpty && DateTime.now().millisecondsSinceEpoch - _touchMs > 4000) {
        _ui = false;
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
        if (_failRetries < 4 && _lastPlayUrl != null && !_retrying) {
          // a slow / busy server often makes the first try fail: open it again by itself, from where it was
          _retrying = true;
          _failRetries++;
          final at = _pos.value > 1 ? _pos.value : (widget.start > 1 ? widget.start : _resume);
          _log('open failed (${m['merr']}), retry $_failRetries at ${at.round()}');
          Future<void>.delayed(Duration(milliseconds: 1200 * _failRetries), () async {
            try {
              if (!mounted) return;
              await _av.invokeMethod('open', {'url': _lastPlayUrl, 'scrub': _lastScrubUrl ?? ''});
      _sendStackPref();
              if (at > 1) await _av.invokeMethod('seek', {'t': at, 'fast': false});
              await _av.invokeMethod('play');
            } catch (_) {}
            _retrying = false;
          });
        } else if (!_retrying) {
          _error = 'This video could not be played. Tap Back, then Next, to try again.';
          changed = true;
        }
      }
      final pp = (m['pos'] as num).toDouble();
      if (_relT != null) {
        // just let go of the timeline: ignore stale reports for a moment so the cursor stays where the finger left it
        final since = DateTime.now().millisecondsSinceEpoch - _relMs;
        if (since < 1200 && (pp - _relT!).abs() > 2 + (_playing ? since / 1000.0 : 0)) {
          if (changed) setState(() {});
          return;
        }
        _relT = null;
      }
      if (_jumpT != null && !((pp - _jumpT!).abs() < 4 && ready)) {
        if (changed) setState(() {});
        return;
      }
      if (_jumpT != null) {
        _jumpT = null;
        changed = true;
      }
      _pos.value = pp;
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
    // controls stay put while you scrub (they used to hide on every touch of the timeline and flash back on release)
    if (_hideCtl) {
      _hideCtl = false;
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
    if (_scrubbing || now - _relMs < 1500) {
      // while the finger is down (and a moment after) the strip stays still, so the cursor moves along it like on the top strip;
      // it only scrolls when the cursor would leave the visible stretch
      if (d < a) {
        target = d;
      } else if (d > a + L) {
        target = d - L;
      } else {
        target = a;
      }
      target = target.clamp(0, math.max(0, _dur - L)).toDouble();
    }
    // time-based glide (same feel at 60 and 120 Hz): the window eases toward its target instead of a fixed step per frame
    final fdt = _lastFrameMs == 0 ? 0.016 : ((now - _lastFrameMs) / 1000.0).clamp(0.004, 0.1);
    _lastFrameMs = now;
    if ((target - a).abs() > 0.002) a += (target - a) * (_scrubbing ? 1.0 : 1 - math.exp(-fdt / 0.09));
    a = a.clamp(0, math.max(0, _dur - L)).toDouble();
    if (_disp.value != d) _disp.value = d;
    if (_a.value != a) _a.value = a;
  }

  @override
  void dispose() {
    if (ViceAssistant.videoId == widget.id) { ViceAssistant.videoId = ""; ViceAssistant.videoPos = null; }
    WidgetsBinding.instance.removeObserver(this);
    _dub?.dispose();
    _anim?.cancel();
    _poll?.cancel();
    _drift?.cancel();
    _save?.cancel();
    _refT?.cancel();
    _thumbT?.cancel();
    _fixT?.cancel();
    _lingerT?.cancel();
    _srT?.cancel();
    _scrubProbe?.cancel();
    _singleT?.cancel();
    _flashT?.cancel();
    _hTimer?.cancel();
    if (_cur == this) _cur = null;
    _syncFull();
    _setSup(false);
    _mc.dispose();
    _dc.dispose();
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
    t = t.clamp(0, _dur).toDouble();
    final from = _pos.value;
    _pos.value = t;
    if ((t - from).abs() < 6) {
      try {
        await _av.invokeMethod('seek', {'t': t, 'fast': false});
      } catch (_) {}
      return;
    }
    final gen = ++_jumpGen;
    if (mounted) setState(() => _jumpT = t);
    for (var attempt = 0; attempt < 2 && gen == _jumpGen; attempt++) {
      try {
        await _av.invokeMethod('seek', {'t': t, 'fast': false});
      } catch (_) {}
      final sw = Stopwatch()..start();
      while (gen == _jumpGen && _jumpT != null && sw.elapsedMilliseconds < (attempt == 0 ? 10000 : 12000)) {
        await Future<void>.delayed(const Duration(milliseconds: 250));
      }
      if (gen != _jumpGen || _jumpT == null) return; // arrived, or a newer jump took over
      _log('jump to ${t.round()} not there after ${sw.elapsedMilliseconds} ms (try ${attempt + 1})');
    }
    if (gen == _jumpGen && mounted) {
      setState(() {
        _jumpT = null;
        _flash = 'Could not reach that spot yet';
      });
      _pos.value = from;
      try {
        await _av.invokeMethod('seek', {'t': from, 'fast': false});
      } catch (_) {}
      _flashT?.cancel();
      _flashT = Timer(const Duration(milliseconds: 2500), () {
        if (mounted) setState(() => _flash = '');
      });
    }
  }

  Future<void> _loadAvatar(String name) async {
    if (_avatars.isEmpty) {
      try {
        final r = jsonDecode((await http.get(Uri.parse('$kViceFinderBase/api/sr/streamers')).timeout(const Duration(seconds: 15))).body) as Map<String, dynamic>;
        for (final s in (r['streamers'] as List)) {
          _avatars['${s['name']}'.toLowerCase()] = '${s['thumb'] ?? ''}';
        }
      } catch (_) {}
    }
    if (mounted) setState(() {});
  }

  /// tap the creator: the player goes to the corner and that creator's videos open (StreamRecorder person, or your own videos matching the name)
  void _openCreator() {
    final name = _creator;
    if (name.isEmpty) return;
    final nav = Navigator.of(context, rootNavigator: true);
    final sr = widget.id.startsWith('sr') || widget.id.startsWith('yt') || _avatars.containsKey(name.toLowerCase());   // YouTube / StreamRecorder people have their videos on the SR list, not in the Library
    _goMini();
    nav.push(MaterialPageRoute<void>(builder: (_) => sr ? ViceCreatorPage.sr(name: name) : ViceCreatorPage.lib(name: name, match: (v) => v.creator.toLowerCase() == name.toLowerCase())));
  }

  /// the button: read the whole video in the background (search, pins, tags), also if it is short
  Future<void> _indexAll() async {
    HapticFeedback.selectionClick();
    String msg;
    try {
      final r = jsonDecode((await http.post(Uri.parse('$kViceFinderBase/api/video/${widget.id}/indexall')).timeout(const Duration(seconds: 20))).body) as Map<String, dynamic>;
      final st = '${r['state']}';
      msg = r['started'] == true ? 'Reading the whole video in the background' : (st == 'done' ? 'Already searchable' : 'Already being read');
    } catch (_) {
      msg = 'Could not start reading';
    }
    if (!mounted) return;
    setState(() => _flash = msg);
    _flashT?.cancel();
    _flashT = Timer(const Duration(milliseconds: 3000), () {
      if (mounted) setState(() => _flash = '');
    });
  }

  Widget _creatorButton() {
    final img = _avatars[_creator.toLowerCase()] ?? '';
    final site = _sub.contains(' · ') ? _sub.split(' · ').last : '';
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: _openCreator,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: const Color(0xFF2A2A36),
            backgroundImage: img.isNotEmpty ? NetworkImage(img) : null,
            child: img.isEmpty ? Text(_creator[0].toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)) : null,
          ),
          const SizedBox(width: 10),
          Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            Text(_creator, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
            if (site.isNotEmpty) Text(site, style: const TextStyle(color: Color(0xFF5A28C0), fontSize: 12)),
          ]),
          const SizedBox(width: 6),
          const Icon(Icons.chevron_right, color: Colors.white54, size: 20),
        ]),
      ),
    );
  }

  Future<void> _loadThumbMeta() async {
    if (widget.id.isEmpty || widget.url != null || (_thumbMeta != null && _thumbMeta!["partial"] != true) || !mounted) return;
    try {
      final r = await http.get(Uri.parse('$_thumbBase/${widget.id}/meta.json')).timeout(const Duration(seconds: 8));
      if (r.statusCode == 200 && mounted) setState(() => _thumbMeta = jsonDecode(r.body) as Map<String, dynamic>);
    } catch (_) {}
  }

  /// the picture for the dragged time, large above the timeline, while the finger is down
  Widget _scrubPreview() {
    // only the time label: the picture itself is the full-screen video behind it
    return ValueListenableBuilder<double>(
      valueListenable: _pos,
      builder: (ctx, t, _) {
        if (!_scrubbing || !_moved || _mini || _jumpT != null) return const SizedBox.shrink();
        return IgnorePointer(
          child: Align(
            alignment: const Alignment(0, 0.55),
            child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5), decoration: BoxDecoration(color: const Color(0xB0000000), borderRadius: BorderRadius.circular(12)), child: Text(fmt(t), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 18))),
          ),
        );
      },
    );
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
  String? _lastPlayUrl, _lastScrubUrl;
  // live recordings converted before the one-picture-size fix freeze when a guest joined: tell which ones, and let one tap redo it
  bool _oldConv = false, _updating = false, _justUpdated = false;
  // saved files whose picture size changes part-way (a guest joins): the phone freezes the picture there; the server can make a one-size copy
  String _fixState = '';
  Timer? _fixT;
  Future<void> _checkFix() async {
    _fixT?.cancel();
    try {
      final r = await http.get(Uri.parse('$kViceFinderBase/api/video/${widget.id}/fixstatus')).timeout(const Duration(seconds: 10));
      if (r.statusCode != 200 || !mounted) return;
      final st = '${(jsonDecode(r.body) as Map)['state']}';
      final was = _fixState;
      setState(() => _fixState = st);
      if (was == 'running' && st == 'fixed') {
        // the fixed copy is ready: open the same address again, the server now serves the new copy
        final at = _pos.value;
        if (_lastPlayUrl != null) {
          await _av.invokeMethod('open', {'url': _lastPlayUrl, 'scrub': _lastScrubUrl ?? ''});
      _sendStackPref();
          if (at > 1) await _av.invokeMethod('seek', {'t': at, 'fast': false});
          await _av.invokeMethod('play');
        }
      }
      if (st == 'checking' || st == 'running') _fixT = Timer(const Duration(seconds: 10), _checkFix);
    } catch (_) {}
  }
  Future<void> _runFix() async {
    try {
      await http.get(Uri.parse('$kViceFinderBase/api/video/${widget.id}/fixrun')).timeout(const Duration(seconds: 15));
    } catch (_) {}
    setState(() => _fixState = 'running');
    _fixT?.cancel();
    _fixT = Timer(const Duration(seconds: 6), _checkFix);
  }
  Future<void> _checkOld() async {
    try {
      final r = await http.get(Uri.parse('$kViceFinderBase/api/sr/live/${widget.id}/status')).timeout(const Duration(seconds: 8));
      if (r.statusCode == 200 && mounted) setState(() => _oldConv = (jsonDecode(r.body) as Map)['old'] == true);
    } catch (_) {}
  }
  Future<void> _updateOld() async {
    if (_updating) return;
    setState(() { _updating = true; _flash = 'Updating this video...'; });
    final at = _pos.value;
    try {
      await http.get(Uri.parse('$kViceFinderBase/api/sr/live/${widget.id}/refresh')).timeout(const Duration(seconds: 20));
      if (_lastPlayUrl != null) {
        await _av.invokeMethod('open', {'url': _lastPlayUrl, 'scrub': _lastScrubUrl ?? ''});
      _sendStackPref();
        if (at > 1) await _av.invokeMethod('seek', {'t': at, 'fast': false});
        await _av.invokeMethod('play');
      }
      if (mounted) setState(() { _oldConv = false; _justUpdated = true; _flash = 'Updated'; });
      Future<void>.delayed(const Duration(seconds: 4), () { if (mounted) setState(() => _justUpdated = false); });
    } catch (e) {
      if (mounted) setState(() => _flash = 'Could not update: $e');
    }
    if (mounted) setState(() => _updating = false);
    _flashT?.cancel();
    _flashT = Timer(const Duration(milliseconds: 1500), () {
      if (mounted) setState(() => _flash = '');
    });
  }
  int _failRetries = 0;
  bool _retrying = false;
  bool _lingerPreview = false; // keep the preview picture up for a moment after the finger lifts
  Timer? _lingerT;
  int _edgeMs = 0;
  double _edgeDir = 0;
  int _relMs = 0;
  double? _relT;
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
    _lingerT?.cancel();
    _lingerPreview = false;
    _x0 = _lastX = e.localPosition.dx;
    _v = 0;
    _lastMs = _lastMoveMs = _downMs = DateTime.now().millisecondsSinceEpoch;
    _moved = false;
    _flingGen++;
    _vs = 0;
    _scrubbing = true;
    _wasPlaying = _playing;
    _tlDirect = true;
    _tlJog = false;
    _edgeMs = 0;
    _edgeDir = 0;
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
      if (!_scrubbing || _pinching || !_moved || _w <= 0) return;
      final now = DateTime.now().millisecondsSinceEpoch;
      final dt = math.min(0.1, (now - last) / 1000.0);
      last = now;
      // finger pushed against the left/right edge while it was moving that way: keep scrubbing on, slow at first, then faster
      const m = 26.0;
      final atR = _lastX >= _w - m && _edgeDir > 0;
      final atL = _lastX <= m && _edgeDir < 0;
      if (!atR && !atL) {
        _edgeMs = 0;
        return;
      }
      if (_edgeMs == 0) _edgeMs = now;
      final held = math.min(4.0, (now - _edgeMs) / 1000.0);
      final win = math.min(_viewLen, _dur);
      final sp = win * 0.1 * math.exp(0.5 * held) * (atR ? 1 : -1);
      _pos.value = (_pos.value + sp * dt).clamp(0, _dur).toDouble();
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
    _vs = _vs * 0.5 + ((x - _lastX) / dtm) * 0.5;
    // same direction as the whole-video strip above: finger right = later in the video
    // 1:1 with the finger for small drags; the further from where you grabbed, the more each pixel is worth (exponential)
    final far = ((x - _x0).abs() / w - 0.12).clamp(0.0, 1.0);
    final g = 1 + 3 * (math.exp(3.0 * far) - 1) / (math.exp(3.0) - 1);
    final dt = (x - _lastX) / w * math.min(_viewLen, _dur) * kTimelineDragSpeed * g;
    if ((x - _lastX).abs() > 0.5) _edgeDir = (x - _lastX).sign;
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
    final tlWas = _tlDirect;
    _tlDirect = false;
    if (!_moved) {
      // tap on the timeline: go straight there
      final t = (_a.value + e.localPosition.dx / w * math.min(_viewLen, _dur)).clamp(0, _dur).toDouble();
      _pos.value = t;
      await _exactSeek(t);
      _scrubbing = false;
      if (mounted) setState(() {});
      return;
    }
    // let go while still moving: the timeline keeps gliding and slows down (momentum), like a flicked list
    if (tlWas && DateTime.now().millisecondsSinceEpoch - _lastMoveMs < 90 && _vs.abs() > 0.3 && _w > 0) {
      final gen = ++_flingGen;
      var v = _vs * 1000 / _w * math.min(_viewLen, _dur) * kTimelineDragSpeed; // seconds of video per second
      v = v.clamp(-math.min(_viewLen, _dur) * 3, math.min(_viewLen, _dur) * 3).toDouble();
      var last = DateTime.now().millisecondsSinceEpoch;
      while (v.abs() > 0.8 && gen == _flingGen && mounted) {
        await Future<void>.delayed(const Duration(milliseconds: 16));
        if (gen != _flingGen) return; // a new touch took over: it owns the scrub now
        final n = DateTime.now().millisecondsSinceEpoch;
        final dt = math.min(0.05, (n - last) / 1000.0);
        last = n;
        final np = (_pos.value + v * dt).clamp(0, _dur).toDouble();
        if (np == _pos.value) break;
        _pos.value = np;
        _scrubSeek(np);
        v *= math.exp(-4.2 * dt);
      }
      if (gen != _flingGen) return;
    }
    final sw = Stopwatch()..start();
    while (_seeking && sw.elapsedMilliseconds < 1500) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    try {
      await _av.invokeMethod('scrubEnd', {'t': _pos.value, 'resume': _wasPlaying}).timeout(const Duration(seconds: 3));
    } catch (_) {}
    _relMs = DateTime.now().millisecondsSinceEpoch;
    _relT = _pos.value;
    _polledPos = _pos.value;
    _polledAt = _relMs;
    _scrubbing = false;
    if (mounted) setState(() {});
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
    if (mv.distance > 24 || now - _tapDownMs > 450) return;
    final x = e.localPosition.dx;
    final zone = x < w * 0.4 ? -1 : (x > w * 0.6 ? 1 : 0);
    if (now - _lastTapMs < 600) {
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
  // StreamRecorder recordings: they play from the stream at once while the search layer is read in the background
  Timer? _srT;
  bool _srBusy = false, _srDoneFlash = false;
  double _srLastRefresh = 0;
  List<List<double>> _srRanges = const [];
  String? _srError;
  bool get _isSr => !_direct && widget.id.startsWith('sr');
  Future<void> _srPoll() async {
    if (!mounted || !_isSr) return;
    try {
      final r = jsonDecode((await http.get(Uri.parse('$kViceFinderBase/api/sr/state/${widget.id}')).timeout(const Duration(seconds: 8))).body) as Map<String, dynamic>;
      final cov = ((r['covered'] ?? 0) as num).toDouble();
      final dur = ((r['duration'] ?? 0) as num).toDouble();
      final done = r['done'] == true;
      final job = r['job'];
      if (dur > 0 && (_dur - dur).abs() > 1 && _dur <= 1.5) {
        _dur = dur;
        _viewLen = math.min(300, _dur);
      }
      _srRanges = [for (final x in (r['ranges'] as List? ?? const [])) [((x[0] ?? 0) as num).toDouble(), ((x[1] ?? 0) as num).toDouble()]];
      _srError = (job is Map && job['state'] == 'error') ? (job['error'] ?? 'Could not read this recording').toString() : null;
      final grew = cov - _srLastRefresh >= 45 || (done && cov != _srLastRefresh);
      _covered = done ? _dur : cov;
      final wasBusy = _srBusy;
      _srBusy = !done && _srError == null;
      if (grew) {
        _srLastRefresh = cov;
        if (_on.isNotEmpty) _refreshTags(force: true);
      }
      if (wasBusy && done) {
        _srDoneFlash = true;
        Future<void>.delayed(const Duration(seconds: 4), () {
          if (mounted) setState(() => _srDoneFlash = false);
        });
      }
      if (done || _srError != null) _srT?.cancel();
      if (mounted) setState(() {});
    } catch (_) {}
  }

  Widget _srChip() {
    final pct = _dur > 0 ? (_covered / _dur).clamp(0.0, 1.0) : 0.0;
    final show = _srDoneFlash || _srError != null;   // nothing while reading (2026-11-23): only 'Search ready' and errors
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 260),
      transitionBuilder: (c, a) => FadeTransition(opacity: a, child: ScaleTransition(scale: Tween<double>(begin: 0.92, end: 1).animate(a), child: c)),
      child: !show
          ? const SizedBox.shrink(key: ValueKey('none'))
          : Container(
              key: ValueKey(_srError != null ? 'err' : (_srDoneFlash ? 'done' : 'busy')),
              margin: const EdgeInsets.only(left: 8),
              padding: const EdgeInsets.fromLTRB(10, 6, 12, 6),
              decoration: BoxDecoration(color: const Color(0x66000000), borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0x33FFFFFF))),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                if (_srError != null) const Icon(Icons.error_outline, size: 15, color: Color(0xFFF1F1F4))
                else if (_srDoneFlash) const Icon(Icons.check_circle, size: 15, color: Color(0xFFF1F1F4))
                else SizedBox(width: 14, height: 14, child: CircularProgressIndicator(value: pct > 0.01 ? pct : null, strokeWidth: 2.2, color: const Color(0xFF5A28C0), backgroundColor: const Color(0x33FFFFFF))),
                const SizedBox(width: 7),
                Text(_srError != null ? 'Search unavailable' : (_srDoneFlash ? 'Search ready' : 'Reading ${(pct * 100).round()}%'), style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
              ]),
            ),
    );
  }

  Future<void> _refreshTags({bool force = false}) async {
    if (!mounted || _direct || _on.isEmpty || _dur <= 0) return;
    if (!force && (_covered <= 0 || _covered >= _dur - 15)) return;
    for (final k in _on.toList()) {
      try {
        final r = jsonDecode((await http.get(Uri.parse('$kViceFinderBase/api/video/${widget.id}/search?q=$k&smart=0')).timeout(const Duration(seconds: 60))).body) as Map<String, dynamic>;
        final res = (r['results'] as List).cast<Map<String, dynamic>>();
        if (res.isEmpty || !mounted || !_on.contains(k)) continue;
        _hits[k] = _hitsFrom(res.first);
        if (!_isSr) _covered = ((res.first['covered'] ?? _covered) as num).toDouble();
      } catch (_) {}
    }
    if (mounted) setState(() {});
  }

  // what the picture shows plus what is SAID (a spoken "boner", "flex" ...) on the same button, one moment per 10 s
  List<_Hit> _hitsFrom(Map<String, dynamic> r) {
    final out = <_Hit>[for (final x in ((r['segments'] as List?) ?? const [])) _Hit(((x['s'] ?? 0) as num).toDouble(), x['weak'] == true)];
    for (final x in ((r['said'] as List?) ?? const [])) {
      final t = ((x['s'] ?? 0) as num).toDouble();
      if (!out.any((h) => (h.t - t).abs() < 10)) out.add(_Hit(t, false));
    }
    out.sort((a, b) => a.t.compareTo(b.t));
    return out;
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
    for (var attempt = 0; attempt < 3; attempt++) {
      try {
        final r = jsonDecode((await http.get(Uri.parse('$kViceFinderBase/api/video/${widget.id}/search?q=$k&smart=0')).timeout(const Duration(seconds: 25))).body) as Map<String, dynamic>;
        final res = (r['results'] as List).cast<Map<String, dynamic>>();
        final segs = res.isEmpty ? <dynamic>[] : (res.first['segments'] as List);
        if (res.isNotEmpty) _covered = ((res.first['covered'] ?? 0) as num).toDouble();
        _hits[k] = _hitsFrom(res.isEmpty ? <String, dynamic>{} : res.first);
        _log('tag $k -> ${_hits[k]!.length} moments');
        break;
      } catch (e) {
        _log('tag $k attempt ${attempt + 1} FAILED $e');
        if (attempt == 2 || !mounted || !_on.contains(k)) {
          _on.remove(k);
        } else {
          await Future<void>.delayed(const Duration(seconds: 2));
        }
      }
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
  int _ambT = -1, _ambB = -1;     // colours of the picture (top / bottom half): the screen behind it follows them
  int _touchMs = 0;              // last finger on the player: the controls fade away when it has been quiet for a while
  // the upright size / shape of the picture, kept while it is sideways and put back when you come out of full screen
  ({double s, double tx, double ty, bool filled})? _uprightZoom;
  double _dragVy = 0;     // finger speed (px/s, down = +) of the swipe, so letting go carries on at that speed
  int _dragMs = 0;
  final Set<String> _busy = {};

  static String fmt(double s) {
    final t = s.isNaN ? 0 : s.floor();
    final h = t ~/ 3600, m = (t % 3600) ~/ 60, x = t % 60;
    final mm = h > 0 ? m.toString().padLeft(2, '0') : '$m';
    return '${h > 0 ? '$h:' : ''}$mm:${x.toString().padLeft(2, '0')}';
  }

  Widget _qb(String label, VoidCallback f, {bool accent = false}) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            HapticFeedback.mediumImpact();
            f();
          },
          child: Container(
            height: accent ? 40 : 36,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            alignment: Alignment.center,
            decoration: BoxDecoration(color: accent ? const Color(0xFF5A28C0) : const Color(0x73000000), borderRadius: BorderRadius.circular(20)),
            child: Text(label, style: TextStyle(color: accent ? const Color(0xFF26262E) : Colors.white, fontWeight: FontWeight.w600, fontSize: accent ? 15 : 14)),
          ),
        ),
      );

  Widget _queueRow() => Column(mainAxisSize: MainAxisSize.min, children: [
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          _qb('\u2039 Previous', () => widget.onPrevVideo?.call()),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: Text(widget.queueLabel ?? '', style: const TextStyle(color: Colors.white70, fontSize: 12.5, fontWeight: FontWeight.w500))),
          _qb('Next ›', () => widget.onNextVideo?.call()),
        ]),
        if (_fixState == 'mixed') Padding(padding: const EdgeInsets.only(top: 6), child: _qb('Picture size changes: tap to fix', () => _runFix(), accent: true)),
        if (_fixState == 'running') Padding(padding: const EdgeInsets.only(top: 6), child: _qb('Fixing this video... (minutes)', () {}, accent: true)),
        if (_oldConv || _justUpdated) Padding(padding: const EdgeInsets.only(top: 6), child: _qb(_updating ? 'Updating... (takes a few seconds)' : (_justUpdated ? 'Updated ✓  converting fresh copy' : 'Old copy: tap to update'), () => _updateOld(), accent: true)),
      ]);

  static const _speeds = [1.0, 1.25, 1.5, 2.0, 0.5, 0.75];
  String _speedLabel(double v) => '${v == v.roundToDouble() ? v.toInt() : double.parse(v.toStringAsFixed(2))}×';
  void _setSpeed(double v) {
    setState(() {
      _speed = v;
      _flash = 'Speed ${_speedLabel(v)}';
    });
    _av.invokeMethod('speed', {'r': v}).catchError((e) {});
    _flashT?.cancel();
    _flashT = Timer(const Duration(milliseconds: 1200), () {
      if (mounted) setState(() => _flash = '');
    });
  }

  void _cycleSpeed() {
    final i = _speeds.indexOf(_speed);
    _setSpeed(_speeds[(i + 1) % _speeds.length]);
  }

  double _spdBase = 1.0, _spdDx = 0;
  bool _spdMode = false;   // tap the speed button: slide left / right anywhere on the picture to change speed; tap it again = back to 1x
  Widget _speedBtn() => GestureDetector(
        behavior: HitTestBehavior.opaque,
        // tap = back to 1x (or, from 1x, nothing); press the button and slide left / right = slower / faster, following the finger
        onTap: () {
          HapticFeedback.selectionClick();
          if (_spdMode) {
            setState(() => _spdMode = false);
            _setSpeed(1.0);
          } else {
            setState(() => _spdMode = true);
          }
        },
        onHorizontalDragStart: (_) {
          _spdBase = _speed;
          _spdDx = 0;
        },
        onHorizontalDragUpdate: (d) {
          _spdDx += d.delta.dx;
          final v = ((_spdBase + _spdDx / 5 * 0.05) * 20).round() / 20;   // 0.05x per 5 px
          final c = v.clamp(0.25, 4.0).toDouble();
          if (c != _speed) {
            if ((c * 10).round() != (_speed * 10).round()) HapticFeedback.selectionClick();
            _setSpeed(c);
          }
        },
        child: Container(
          constraints: const BoxConstraints(minWidth: 56, minHeight: 44),
          alignment: Alignment.center,
          child: Text(_speedLabel(_speed), style: TextStyle(color: (_speed == 1.0 && !_spdMode) ? Colors.white : const Color(0xFF5A28C0), fontSize: 15, fontWeight: FontWeight.w700)),
        ),
      );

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
    if (_hits[k] == null) return const Color(0xFF5A28C0);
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
          borderRadius: BorderRadius.circular(18),
          color: on ? _tagColor(k) : const Color(0x33FFFFFF),
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          if (busy) const Padding(padding: EdgeInsets.only(right: 6), child: SizedBox(width: 11, height: 11, child: CircularProgressIndicator(strokeWidth: 1.8, color: Colors.white))),
          Text(l, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: on ? const Color(0xFF26262E) : Colors.white)),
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
          _lingerT?.cancel();
          _lingerPreview = false;
          _av.invokeMethod('scrubEnd', {'t': _pos.value, 'resume': _wasPlaying});
          if (mounted) setState(() {});
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: SizedBox(
            height: land ? 30 : 38,
            width: w,
            child: AnimatedBuilder(
              animation: Listenable.merge([_disp, _a]),
              builder: (_, __) => CustomPaint(
                painter: _TimelinePainter(
                  active: _scrubbing,
                  pos: _disp.value,
                  start: _a.value,
                  dur: _dur,
                  len: _viewLen,
                  hits: {for (final e in _hits.entries) e.key: e.value},
                  pins: [for (final p in _pins) p.t],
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
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: SizedBox(
            height: 16,
            width: w,
            child: AnimatedBuilder(
              animation: Listenable.merge([_disp, _a]),
              builder: (_, __) => CustomPaint(
                painter: _OverviewPainter(active: _scrubbing, pos: _disp.value, start: _a.value, len: _viewLen, dur: _dur, hits: {for (final e in _hits.entries) e.key: e.value}, pins: [for (final p in _pins) p.t], order: [for (final (k, _) in cats) k], ranges: _isSr && _srBusy ? _srRanges : null),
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
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _expand,
      onHorizontalDragStart: (_) => _dc.stop(),
      onHorizontalDragUpdate: (d) => setState(() => _mdx += d.delta.dx),
      onHorizontalDragEnd: (d) => _miniRelease(d.velocity.pixelsPerSecond.dx, sz.width),
      onVerticalDragEnd: (d) {
        if (d.velocity.pixelsPerSecond.dy > 600) widget.onClose(_pos.value);
      },
      child: const SizedBox.expand(),
    );
  }

  void _miniRelease(double vx, double w) {
    final away = _mdx.abs() > w * 0.3 || vx.abs() > 900;
    if (away && (vx.abs() < 200 || vx.sign == _mdx.sign || _mdx.abs() > w * 0.5)) {
      final dir = _mdx == 0 ? (vx >= 0 ? 1.0 : -1.0) : _mdx.sign;
      _dc.value = _mdx;
      _dc.animateWith(SpringSimulation(SpringDescription.withDampingRatio(mass: 1, stiffness: 180, ratio: 1.0), _mdx, dir * w * 1.1, vx)).whenComplete(() { if (mounted) widget.onClose(_pos.value); });
    } else {
      _dc.value = _mdx;
      _dc.animateWith(SpringSimulation(SpringDescription.withDampingRatio(mass: 1, stiffness: 420, ratio: 0.85), _mdx, 0, vx));
    }
  }

  Widget _miniStrip(Size sz, Rect r, double t) {
    final fade = (1 - (_mdx.abs() / sz.width)).clamp(0.0, 1.0).toDouble();
    return Positioned(
      left: _mdx,
      top: r.top,
      width: sz.width,
      height: r.height,
      child: IgnorePointer(
        ignoring: t < 0.9,
        child: Opacity(
          opacity: (t * fade).clamp(0.0, 1.0).toDouble(),
          child: Material(
            color: VC.surface,
            child: Container(
              decoration: const BoxDecoration(border: Border(top: BorderSide(color: VC.divider, width: 0.5))),
              padding: EdgeInsets.only(left: r.width + 12),
              child: Row(children: [
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: _expand,
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(_title.isEmpty ? 'Playing' : _title, maxLines: 1, overflow: TextOverflow.ellipsis, style: VT.title.copyWith(fontSize: 14)),
                      if (_creator.isNotEmpty) Text(_creator, maxLines: 1, overflow: TextOverflow.ellipsis, style: VT.meta.copyWith(fontSize: 12)),
                    ]),
                  ),
                ),
                ViceIconBtn(icon: _playing ? Icons.pause_rounded : Icons.play_arrow_rounded, size: 28, onTap: () {
                  setState(() => _playing = !_playing);
                  _av.invokeMethod(_playing ? 'play' : 'pause');
                }),
                ViceIconBtn(icon: Icons.close_rounded, onTap: () => widget.onClose(_pos.value)),
              ]),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // no fullscreen button: sideways = fullscreen (status bar hidden), upright = the same full-bleed picture
    final land = !_mini && MediaQuery.of(context).orientation == Orientation.landscape;
    if (!_orInit || land != _fs) {
      final wasInit = _orInit, wasFs = _fs;
      _orInit = true;
      _fs = land;
      if (wasInit && land && !wasFs && (_filled || (_zs - 1).abs() > 0.03)) _uprightZoom = (s: _zs, tx: _ztx, ty: _zty, filled: _filled);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _applyOrient(land);
        final keep = !land ? _uprightZoom : null;
        if (!land) _uprightZoom = null;
        _filled = false;
        _resetZoom();
        if (keep != null && mounted && !_mini) {
          // coming back out of full screen: the same size and shape as before
          _zs = keep.s;
          _ztx = keep.tx;
          _zty = keep.ty;
          _filled = keep.filled;
          _clampPan();
          _xf(_zs, _ztx, _zty);
          setState(() {});
        }
      });
    }
    final infoOn = _info && !land && !_mini;
    final timeText = ValueListenableBuilder<double>(
      valueListenable: _pos,
      builder: (_, p, __) => Text(
        _flash.isNotEmpty ? _flash : '${fmt(p)} / ${fmt(_dur)}',
        textAlign: TextAlign.center,
        style: TextStyle(color: _flash.isNotEmpty ? const Color(0xFF5A28C0) : Colors.white70, fontSize: 12.5, fontWeight: _flash.isNotEmpty ? FontWeight.w700 : FontWeight.w400),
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
      if (!_direct) _ib(Icons.manage_search, _indexAll),
      if (_splitBtn) ...[const SizedBox(width: 18), _ib(_split ? Icons.vertical_split_outlined : Icons.view_agenda_outlined, _toggleSplit)],
      if (_fillRatio() >= 1.03) ...[const SizedBox(width: 18), _ib(_filled ? Icons.fit_screen : Icons.zoom_out_map, _toggleFill)],
      const SizedBox(width: 12),
      _speedBtn(),
      if (_dub != null) ...[const SizedBox(width: 18), _dub!.button(context)],
    ]);
    // YouTube-style: big translucent round buttons in the middle of the picture
    Widget cb(IconData i, double d, double sz, VoidCallback f) => GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            HapticFeedback.selectionClick();
            f();
          },
          child: Container(width: d, height: d, decoration: const BoxDecoration(color: Color(0x80000000), shape: BoxShape.circle), child: Icon(i, size: sz, color: Colors.white)),
        );
    final centerRow = Row(mainAxisSize: MainAxisSize.min, children: [
      cb(Icons.skip_previous_rounded, 54, 30, () => _jump(-1)),
      const SizedBox(width: 38),
      cb(_playing ? Icons.pause_rounded : Icons.play_arrow_rounded, 76, 48, () {
        setState(() => _playing = !_playing);
        _av.invokeMethod(_playing ? 'play' : 'pause');
      }),
      const SizedBox(width: 38),
      cb(Icons.skip_next_rounded, 54, 30, () => _jump(1)),
    ]);
    final actionItems = <Widget>[
      _speedBtn(),
      if (!_direct) _ib(Icons.push_pin_outlined, _togglePin),
      if (!_direct) _ib(Icons.manage_search, _indexAll),
      if (_splitBtn) _ib(_split ? Icons.vertical_split_outlined : Icons.view_agenda_outlined, _toggleSplit),
      if (_fillRatio() >= 1.03) _ib(_filled ? Icons.fit_screen : Icons.zoom_out_map, _toggleFill),
      if (_dub != null) _dub!.button(context),
    ];
    final actionPill = actionItems.isEmpty
        ? const SizedBox.shrink()
        : Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(color: const Color(0x73000000), borderRadius: BorderRadius.circular(26)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [for (var i = 0; i < actionItems.length; i++) ...[if (i > 0) const SizedBox(width: 10), actionItems[i]]]),
          );
    final timeRow = Row(children: [
      Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: const Color(0x8C000000), borderRadius: BorderRadius.circular(14)), child: timeText),
      const Spacer(),
      GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.selectionClick();
          _goFs();
        },
        child: Container(width: 38, height: 38, decoration: const BoxDecoration(color: Color(0x73000000), shape: BoxShape.circle), child: const Icon(Icons.fullscreen_rounded, size: 24, color: Colors.white)),
      ),
    ]);
    final buttonsRow = Row(children: [
      if (!land) _ib(_playing ? Icons.pause : Icons.play_arrow, () {
        setState(() => _playing = !_playing);
        _av.invokeMethod(_playing ? 'play' : 'pause');
      }),
      if (_dub != null) _dub!.button(context),
      if (land && !_direct) _ib(Icons.push_pin_outlined, _togglePin),
      if (land) _speedBtn(),
      _ib(Icons.skip_previous_rounded, () => _jump(-1)),
      Expanded(
        child: ValueListenableBuilder<double>(
          valueListenable: _pos,
          builder: (_, p, __) => Text(
            _flash.isNotEmpty ? _flash : '${fmt(p)} / ${fmt(_dur)}',
            textAlign: TextAlign.center,
            style: TextStyle(color: _flash.isNotEmpty ? const Color(0xFF5A28C0) : Colors.white70, fontSize: 13, fontWeight: _flash.isNotEmpty ? FontWeight.w700 : FontWeight.w400, fontFeatures: const [FontFeature.tabularFigures()]),
          ),
        ),
      ),
      _ib(Icons.skip_next_rounded, () => _jump(1)),
      if (!_direct && !land) _ib(Icons.push_pin_outlined, _togglePin),
      if (!_direct) _ib(Icons.manage_search, _indexAll),
      if (land && _splitBtn) _ib(_split ? Icons.vertical_split_outlined : Icons.view_agenda_outlined, _toggleSplit),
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
                Text(_title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800, height: 1.2)),
                if (_sub.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 2), child: Text(_sub, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFFC9CCDA), fontSize: 13, fontWeight: FontWeight.w500))),
              ]),
            ),
            if (_isSr) _srChip(),
          ]),
        )),
        Expanded(
          child: Stack(children: [
            Positioned.fill(
              child: (land || infoOn)
                  ? const SizedBox.shrink()
                  : Center(child: IgnorePointer(ignoring: _hideCtl, child: AnimatedOpacity(opacity: _hideCtl ? 0 : 1, duration: const Duration(milliseconds: 120), child: centerRow))),
            ),
            if (_spdMode && !infoOn)
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onHorizontalDragStart: (_) {
                    _spdBase = _speed;
                    _spdDx = 0;
                  },
                  onHorizontalDragUpdate: (d) {
                    _spdDx += d.delta.dx;
                    final v = ((_spdBase + _spdDx / 120 * 0.25) * 20).round() / 20;
                    final c = v.clamp(0.25, 4.0).toDouble();
                    if (c != _speed) {
                      if ((c * 10).round() != (_speed * 10).round()) HapticFeedback.selectionClick();
                      _setSpeed(c);
                    }
                  },
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                      decoration: BoxDecoration(color: const Color(0x99000000), borderRadius: BorderRadius.circular(30)),
                      child: Text('<   ${_speedLabel(_speed)}   >', style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
                    ),
                  ),
                ),
              ),
          ]),
        ),
        // bottom panel: searches, buttons, timeline (full screen only; the info view has them under the picture)
        if (!infoOn) Container(
          padding: EdgeInsets.fromLTRB(land ? 24 : 12, land ? 10 : 12, land ? 24 : 12, math.max(MediaQuery.of(context).padding.bottom, 21) + (land ? 14 : 18)),
          decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0x00000000), Color(0x99000000)])),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            // upright: the two timelines first (whole-video strip, then the zoomable one), then buttons, then searches
            if (!land && (_filled || (_zs - 1).abs() > 0.03)) _panWheel(),
            if (!land) AnimatedOpacity(opacity: _hideCtl ? 0 : 1, duration: const Duration(milliseconds: 120), child: Padding(padding: const EdgeInsets.only(bottom: 6), child: timeRow)),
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
                const SizedBox(height: 8),
                actionPill,
                if (widget.onNextVideo != null) ...[const SizedBox(height: 8), _queueRow()],
              ]),
            ),
          ]),
        ),
      ],
    );

    final content = Material(
      color: Colors.black.withOpacity(1 - _dragP),
      child: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: (_) { _touchMs = DateTime.now().millisecondsSinceEpoch; },
        onPointerMove: (_) { _touchMs = DateTime.now().millisecondsSinceEpoch; },
        child: Stack(
        fit: StackFit.expand,
        children: [
          // behind the picture: soft colours taken from the video itself instead of plain black
          Positioned.fill(child: IgnorePointer(child: AnimatedContainer(
            duration: const Duration(milliseconds: 900),
            decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [
              _ambT < 0 ? Colors.black : Color.lerp(Colors.black, Color(0xFF000000 | _ambT), 0.55)!,
              _ambB < 0 ? Colors.black : Color.lerp(Colors.black, Color(0xFF000000 | _ambB), 0.55)!,
            ])),
          ))),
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
                  _ozArm = _lastTapMs > 0 && _tapDownMs - _lastTapMs < 380;
                  _oz = false;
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
                  if (_ozArm && _pp.length == 1 && !_picPinch && _tapDown != null) {
                    final od = e.localPosition - _tapDown!;
                    if (!_oz && od.dy.abs() > 22 && od.dy.abs() > od.dx.abs() * 1.5) {
                      _oz = true;
                      _ozY0 = e.localPosition.dy;
                      _ozS0 = _zs;
                      _ozTx0 = _ztx;
                      _ozTy0 = _zty;
                      _holdT?.cancel();
                      _singleT?.cancel();
                      if (_hold2) {
                        _hold2 = false;
                        _av.invokeMethod('rate', {'r': _speed});
                        _flash = '';
                      }
                      HapticFeedback.selectionClick();
                    }
                    if (_oz) {
                      final s2 = (_ozS0 * math.exp((e.localPosition.dy - _ozY0) / 220)).clamp(0.4, 8.0).toDouble();
                      _zs = s2;
                      _ztx = _ozTx0 * s2 / _ozS0;
                      _zty = _ozTy0 * s2 / _ozS0;
                      if (_zs > 1) _clampPan();
                      _xf(_zs, _ztx, _zty);
                      return;
                    }
                  }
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
                      if (_hold2) {
                        // the 2x hold had started: go back to normal speed, the slide takes over
                        _av.invokeMethod('rate', {'r': _speed});
                        _flash = '';
                      }
                      _jogBase = 0;
                      _hold2 = false;
                      _skimming = false;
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
                      _av.invokeMethod('scrubBegin');
                      HapticFeedback.selectionClick();
                    }
                    if (_hSeek) {
                      final x = e.localPosition.dx, nowMs = DateTime.now().millisecondsSinceEpoch;
                      _hOff = x - _hX0;
                      _hLast = x;
                      _hLastMs = nowMs;
                      // direct: the picture goes exactly as far as your finger went (right = forward, left = back), and stays put when you stop
                      final t = (_hBase + _hOff / math.max(200.0, _bw) * kSwipeSeconds).clamp(0, _dur).toDouble();
                      _pos.value = t;
                      _scrubSeek(t);
                      setState(() => _flash = '${_hOff >= 0 ? '▶▶' : '◀◀'} ${fmt(t)}');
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
                      if (!_drag && dd.dy.abs() > 28 && dd.dy.abs() > dd.dx.abs() * 1.2) {
                        _drag = true;
                        _dragVy = 0;
                        _dragMs = 0;
                        _holdT?.cancel();
                        _singleT?.cancel();
                      }
                      if (_drag) {
                        _dragDy = dd.dy;
                        if (_fs) {
                          // sideways: nothing moves, a swipe down just leaves full screen
                        } else if (widget.onMinimize != null) {
                          final nowMs = e.timeStamp.inMilliseconds;
                          if (_dragMs > 0 && nowMs > _dragMs) _dragVy = _dragVy * 0.6 + (e.delta.dy / ((nowMs - _dragMs) / 1000.0)) * 0.4;
                          _dragMs = nowMs;
                          _mc.value = ((dd.dy - 28) / (_bh * 0.6)).clamp(0.0, 1.0).toDouble();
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
                  _oz = false;
                  _ozArm = false;
                  if (_hSeek) {
                    _hSeek = false;
                    _hTimer?.cancel();
                    _scrubbing = false;
                    _av.invokeMethod('scrubEnd', {'t': _pos.value, 'resume': _wasPlaying});
                  }
                  if (_hold2) {
                    _hold2 = false;
                    _av.invokeMethod('rate', {'r': _speed});
                    setState(() => _flash = '');
                  }
                  if (_pp.isEmpty) _picPinch = false;
                },
                onPointerUp: (e) async {
                  _pp.remove(e.pointer);
                  _holdT?.cancel();
                  if (_oz) {
                    _oz = false;
                    _ozArm = false;
                    _tapDown = null;
                    _lastTapMs = 0;
                    _singleT?.cancel();
                    _filled = false;
                    if ((_zs - 1).abs() < 0.05) {
                      _resetZoom(animate: true);
                    } else {
                      setState(() {});
                    }
                    return;
                  }
                  _ozArm = false;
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
                    _av.invokeMethod('rate', {'r': _speed});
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
                    if (_creator.isNotEmpty) _creatorButton() else if (_sub.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 2), child: Text(_sub, style: const TextStyle(color: Color(0xFF5A28C0), fontSize: 13, fontWeight: FontWeight.w600))),
                    const SizedBox(height: 14),
                    if (!_direct) Wrap(spacing: 8, runSpacing: 8, children: [
                      for (final (k, l) in cats) SizedBox(width: 108, height: 34, child: _cat(k, l)),
                    ]),
                    const SizedBox(height: 8),
                    if (!_direct) TextButton.icon(onPressed: _indexAll, icon: const Icon(Icons.manage_search, size: 18, color: Colors.white70), label: const Text('Index the whole video (search it)', style: TextStyle(color: Colors.white70))),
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
                      child: Text('Search has only read up to ${fmt(_covered)} of ${fmt(_dur)} so far. It is still reading this video; the tags update on their own.', style: const TextStyle(color: Color(0xFF5A28C0), fontSize: 13)),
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
              child: AnimatedOpacity(opacity: (_ui && !_drag && !_mini) ? 1 : 0, duration: const Duration(milliseconds: 380), curve: Curves.easeInOut, child: overlay),
            ),
          ),
          if (_dub != null && !_mini) Positioned.fill(child: _dub!.overlay()),
          Positioned.fill(child: _scrubPreview()),
          if (_jumpT != null && !_mini)
            Positioned.fill(
              child: IgnorePointer(
                child: ColoredBox(
                  color: const Color(0x66000000),
                  child: Center(
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      const SizedBox(width: 34, height: 34, child: CircularProgressIndicator(color: Color(0xFF5A28C0), strokeWidth: 3)),
                      const SizedBox(height: 12),
                      Text(fmt(_jumpT!), style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      const Text('Loading this spot...', style: TextStyle(color: Colors.white70, fontSize: 13)),
                    ]),
                  ),
                ),
              ),
            ),
        ],
      ),
      ),
    );
    if (widget.onMinimize == null) return content;
    return AnimatedBuilder(
      animation: _mc,
      builder: (ctx, _) {
        final sz = MediaQuery.of(ctx).size;
        final pad = MediaQuery.of(ctx).padding;
        final t = _mc.value;
        final mr = _miniRect(sz, pad);
        final r = Rect.lerp(Offset.zero & sz, mr, t)!.shift(Offset(_mdx * t, 0));
        return Positioned.fill(
          child: Stack(children: [
            if (t > 0.001) _miniStrip(sz, mr, t),
            Positioned.fromRect(rect: r, child: ClipRRect(borderRadius: BorderRadius.circular(0), child: content)),
          ]),
        );
      },
    );
  }
}

class _TimelinePainter extends CustomPainter {
  _TimelinePainter({required this.pos, required this.start, required this.dur, required this.len, required this.hits, required this.pins, required this.order, this.active = false});
  final double pos, start, dur, len;
  final bool active;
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
    const accent = Color(0xFF5A28C0);
    final L = math.min(len, dur);
    final a = start;
    double x(double t) => (t - a) / L * w;
    final ty = h - 13.0;   // the track
    final cx = x(pos);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(0, 0, w, h), const Radius.circular(10)), Paint()..color = const Color(0x40000000));
    // track: played part in purple, the rest soft white
    final track = RRect.fromRectAndRadius(Rect.fromLTWH(0, ty - 2, w, 4), const Radius.circular(2));
    canvas.drawRRect(track, Paint()..color = const Color(0x40FFFFFF));
    final playedW = cx.clamp(0.0, w).toDouble();
    if (playedW > 0) canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(0, ty - 2, playedW, 4), const Radius.circular(2)), Paint()..color = accent);
    // time labels + small ticks
    final st = _step(L, w);
    final tp = TextPainter(textDirection: TextDirection.ltr);
    final tick = Paint()..color = const Color(0x55FFFFFF);
    for (double t = (a / st).ceil() * st; t <= a + L; t += st) {
      final px = x(t);
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(px - 0.5, ty - 6, 1, 3), const Radius.circular(0.5)), tick);
      tp.text = TextSpan(text: _ViceNativePlayerState.fmt(t), style: const TextStyle(color: Color(0xCCFFFFFF), fontSize: 10, fontWeight: FontWeight.w500, fontFeatures: [FontFeature.tabularFigures()]));
      tp.layout();
      final lx = math.min(math.max(2.0, px - tp.width / 2), w - tp.width - 2);
      if (lx < cx + 14 && lx + tp.width > cx - 14 && (cx - px).abs() < 40) continue; // the knob never covers a time label
      tp.paint(canvas, Offset(lx, 2));
    }
    // search hits: round dots on the track
    var ci = 0;
    for (final k in order) {
      final l = hits[k];
      if (l == null) continue;
      final col = _ViceNativePlayerState.colors[ci++ % _ViceNativePlayerState.colors.length];
      for (final hit in l) {
        if (hit.t < a || hit.t > a + L) continue;
        final px = x(hit.t);
        canvas.drawCircle(Offset(px, ty), 4.2, Paint()..color = const Color(0xFF141418));
        canvas.drawCircle(Offset(px, ty), 3, Paint()..color = col.withValues(alpha: hit.weak ? 0.5 : 1));
      }
    }
    // your pins: red markers standing on the track
    final pinP = Paint()..color = const Color(0xFFF1F1F4);
    for (final t in pins) {
      if (t < a || t > a + L) continue;
      final px = x(t);
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(px - 1, ty - 11, 2, 11), const Radius.circular(1)), pinP);
      canvas.drawCircle(Offset(px, ty - 11), 4, pinP);
      canvas.drawCircle(Offset(px, ty - 11), 1.5, Paint()..color = Colors.white);
    }
    // the knob (a button, like YouTube's)
    final r = active ? 10.5 : 8.0;
    canvas.drawCircle(Offset(cx, ty + 1), r + 1.5, Paint()..color = const Color(0x55000000)..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.5));
    canvas.drawCircle(Offset(cx, ty), r, Paint()..color = Colors.white);
    canvas.drawCircle(Offset(cx, ty), r - 3.5, Paint()..color = accent);
  }

  @override
  bool shouldRepaint(covariant _TimelinePainter o) => true;
}


class _OverviewPainter extends CustomPainter {
  _OverviewPainter({required this.pos, required this.start, required this.len, required this.dur, required this.hits, required this.pins, required this.order, this.ranges, this.active = false});
  final List<List<double>>? ranges; // times already searchable (null = everything)
  final double pos, start, len, dur;
  final bool active;
  final List<double> pins;
  final Map<String, List<_Hit>> hits;
  final List<String> order;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    const accent = Color(0xFF5A28C0);
    final d = dur <= 0 ? 1.0 : dur;
    double x(double t) => t / d * w;
    final cy = h / 2;
    final trackR = RRect.fromRectAndRadius(Rect.fromLTWH(0, cy - 1.5, w, 3), const Radius.circular(1.5));
    canvas.drawRRect(trackR, Paint()..color = const Color(0x40FFFFFF));
    canvas.save();
    canvas.clipRRect(trackR);
    final rg = ranges;
    if (rg != null) {
      // not read yet: a soft diagonal hatch, so it is clear nothing is hidden there, it just has not been searched
      var from = 0.0;
      final hatch = Paint()..color = const Color(0x33000000)..strokeWidth = 1.4;
      void gap(double a, double b) {
        if (b - a <= 0) return;
        final r = Rect.fromLTRB(x(a), cy - 3, x(b), cy + 3);
        canvas.save();
        canvas.clipRect(r);
        for (double i = r.left - 6; i < r.right; i += 4) {
          canvas.drawLine(Offset(i, cy + 3), Offset(i + 6, cy - 3), hatch);
        }
        canvas.restore();
      }
      for (final r in rg) {
        gap(from, r[0]);
        from = math.max(from, r[1]);
      }
      gap(from, d);
    }
    canvas.drawRect(Rect.fromLTWH(0, cy - 1.5, x(pos).clamp(0.0, w).toDouble(), 3), Paint()..color = accent);
    canvas.restore();
    // where the zoomed timeline below is looking
    final L = math.min(len, d);
    final box = RRect.fromRectAndRadius(Rect.fromLTWH(x(start), 2, math.max(8, x(start + L) - x(start)), h - 4), const Radius.circular(4));
    canvas.drawRRect(box, Paint()..color = const Color(0x14FFFFFF));
    canvas.drawRRect(box, Paint()..style = PaintingStyle.stroke..strokeWidth = 1.0..color = const Color(0x99FFFFFF));
    var ci = 0;
    for (final k in order) {
      final l = hits[k];
      if (l == null) continue;
      final col = _ViceNativePlayerState.colors[ci++ % _ViceNativePlayerState.colors.length];
      for (final hit in l) {
        canvas.drawCircle(Offset(x(hit.t), cy), 1.8, Paint()..color = col.withValues(alpha: hit.weak ? 0.5 : 1));
      }
    }
    for (final t in pins) {
      canvas.drawCircle(Offset(x(t), cy), 3, Paint()..color = const Color(0xFFF1F1F4));
      canvas.drawCircle(Offset(x(t), cy), 1.1, Paint()..color = Colors.white);
    }
    final cx = x(pos);
    final r = active ? 7.5 : 5.5;
    canvas.drawCircle(Offset(cx, cy + 1), r + 1.2, Paint()..color = const Color(0x55000000)..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2));
    canvas.drawCircle(Offset(cx, cy), r, Paint()..color = Colors.white);
    canvas.drawCircle(Offset(cx, cy), r - 2.5, Paint()..color = accent);
  }

  @override
  bool shouldRepaint(covariant _OverviewPainter o) => true;
}
