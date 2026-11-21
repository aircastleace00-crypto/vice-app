import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import 'vice_native_player.dart';

/// The Video finder as a window that can be minimized: it keeps running (same page, same video,
/// same position) in a small draggable window while you use the rest of the app.
class ViceFinderFloat {
  ViceFinderFloat._();

  static OverlayEntry? _entry;
  static final ValueNotifier<bool> _hidden = ValueNotifier<bool>(false);
  static final ValueNotifier<bool> _mini = ValueNotifier<bool>(false);
  static final ValueNotifier<bool> _pageFs = ValueNotifier<bool>(false);
  static final ValueNotifier<Offset> _pos = ValueNotifier<Offset>(const Offset(-1, -1));
  static InAppWebViewController? _web;
  static final ValueNotifier<bool> _closing = ValueNotifier<bool>(false);
  static final ValueNotifier<bool> _paused = ValueNotifier<bool>(false);

  static bool get isOpen => _entry != null;

  static OverlayState? _ov;
  static OverlayEntry? _nativeEntry;

  /// Native player (Apple video engine) on top of the finder; closing it hands the position back to the page.
  // "Watch all" queue (set by the page): next / back buttons in the native player go to the next video in this list
  static List<String> _queue = [];
  static List<int> _qLikes = [];
  static int _qi = 0;
  static void _queueGo(int d) {
    if (_queue.isEmpty) return;
    _qi = (_qi + d + _queue.length) % _queue.length;
    openNative(_queue[_qi], 0);
  }

  static void openNative(String id, double start) {
    _hidden.value = false;
    _mini.value = false;
    final ov = _ov;
    if (ov == null) return;
    if (_nativeEntry != null) {
      // same video already in the corner: bring it back to full size; a different one replaces it
      if (ViceNativePlayer.expandIfSame(id)) return;
      _nativeEntry!.remove();
      _nativeEntry = null;
    }
    _nativeEntry = OverlayEntry(
      builder: (ctx) => ViceNativePlayer(
        id: id,
        start: start,
        queueLabel: (_queue.isNotEmpty && _queue.contains(id)) ? '♥ ${_qLikes.length > _queue.indexOf(id) ? _qLikes[_queue.indexOf(id)] : 0} · ${_queue.indexOf(id) + 1} of ${_queue.length}' : null,
        onNextVideo: (_queue.isNotEmpty && _queue.contains(id)) ? () { _qi = _queue.indexOf(id); _queueGo(1); } : null,
        onPrevVideo: (_queue.isNotEmpty && _queue.contains(id)) ? () { _qi = _queue.indexOf(id); _queueGo(-1); } : null,
        onClose: (pos) {
          _nativeEntry?.remove();
          _nativeEntry = null;
          _web?.evaluateJavascript(source: "try{window._vfFromNative(${pos.toStringAsFixed(1)},false,false)}catch(e){}");
        },
        // pulled down into the corner: the player stays alive on top, the page just shows the library behind it
        onMinimize: (pos, playing) {
          _hidden.value = false;
          _mini.value = false;
          _web?.evaluateJavascript(source: "try{if(location.hash.indexOf('#/v/')===0)location.hash='#/'}catch(e){}");
        },
      ),
    );
    ov.insert(_nativeEntry!);
  }

  /// Open (or bring back) the Video finder.
  static void open(BuildContext context, String url) {
    _hidden.value = false;
    if (_entry != null) {
      _mini.value = false;
      return;
    }
    final overlay = Navigator.of(context, rootNavigator: true).overlay;
    if (overlay == null) return;
    _ov = overlay;
    FocusManager.instance.primaryFocus?.unfocus();
    SystemChannels.textInput.invokeMethod<void>('TextInput.hide');
    _mini.value = false;
    _pageFs.value = false;
    _entry = OverlayEntry(builder: (ctx) => _FinderWindow(url: url));
    overlay.insert(_entry!);
  }

  /// Minimize button: while a video is open the page itself moves it into a corner player and shows the video list;
  /// otherwise (already on the list) the whole window shrinks over the app.
  static Future<void> minimizeSmart() async {
    String? r;
    try {
      final v = await _web?.evaluateJavascript(source: "(window.viceMinimize&&window.viceMinimize())||'none'");
      r = v?.toString();
    } catch (_) {}
    if (r == 'mini') return;
    _hidden.value = true;
  }

  static void minimize() {
    _pageFs.value = false;
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    _hidden.value = true;
  }

  static void expand() => _mini.value = false;

  /// Fades the window out, then removes it.
  static Future<void> close() async {
    if (_entry == null) return;
    try {
      final busy = await _web?.evaluateJavascript(source: '(window.__busy||0)>0');
      if (busy == true || busy.toString() == 'true') {
        _hidden.value = true;
        return;
      }
    } catch (_) {
      // Preserve the page if upload state cannot be checked.
      _hidden.value = true;
      return;
    }
    _closing.value = true;
  }

  static void _remove() {
    _entry?.remove();
    _entry = null;
    _web = null;
    _mini.value = false;
    _closing.value = false;
    _pageFs.value = false;
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }

  static Future<void> togglePlay() async {
    final r = await _web?.evaluateJavascript(source: "(function(){var v=document.querySelector('video');if(!v)return 'none';if(v.paused){v.play();return 'playing'}v.pause();return 'paused'})()");
    _paused.value = r == 'paused';
  }

  static Future<void> syncPaused() async {
    final r = await _web?.evaluateJavascript(source: "(function(){var v=document.querySelector('video');return v&&v.paused?'paused':'playing'})()");
    _paused.value = r == 'paused';
  }
}

class _FinderWindow extends StatefulWidget {
  const _FinderWindow({required this.url});
  final String url;

  @override
  State<_FinderWindow> createState() => _FinderWindowState();
}

class _FinderWindowState extends State<_FinderWindow> with SingleTickerProviderStateMixin {
  late final AnimationController _fade = AnimationController(vsync: this, duration: const Duration(milliseconds: 170), value: 0);
  bool _shownMini = false;
  bool _controls = false;
  DateTime _lastTap = DateTime.fromMillisecondsSinceEpoch(0);
  int _hideGen = 0;
  String get url => widget.url;

  @override
  void initState() {
    super.initState();
    _shownMini = ViceFinderFloat._mini.value;
    ViceFinderFloat._mini.addListener(_onMini);
    ViceFinderFloat._closing.addListener(_onClosing);
    _fade.forward();
  }

  @override
  void dispose() {
    ViceFinderFloat._mini.removeListener(_onMini);
    ViceFinderFloat._closing.removeListener(_onClosing);
    _fade.dispose();
    super.dispose();
  }

  // quick fade out, switch layout, fade in (about a quarter of a second in total)
  Future<void> _onMini() async {
    final want = ViceFinderFloat._mini.value;
    if (want == _shownMini) return;
    await _fade.animateTo(0, duration: const Duration(milliseconds: 90), curve: Curves.easeIn);
    if (!mounted) return;
    setState(() {
      _shownMini = want;
      _controls = false;
    });
    if (want) ViceFinderFloat.syncPaused();
    await _fade.animateTo(1, duration: const Duration(milliseconds: 170), curve: Curves.easeOut);
  }

  Future<void> _onClosing() async {
    if (!ViceFinderFloat._closing.value) return;
    await _fade.animateTo(0, duration: const Duration(milliseconds: 130), curve: Curves.easeIn);
    ViceFinderFloat._remove();
  }

  void _miniTap() {
    final now = DateTime.now();
    if (now.difference(_lastTap) < const Duration(milliseconds: 300)) {
      _lastTap = DateTime.fromMillisecondsSinceEpoch(0);
      ViceFinderFloat.expand(); // double tap = open
      return;
    }
    _lastTap = now;
    ViceFinderFloat.syncPaused();
    setState(() => _controls = true); // single tap = show pause / play
    final gen = ++_hideGen;
    Future<void>.delayed(const Duration(milliseconds: 2800), () {
      if (mounted && gen == _hideGen) setState(() => _controls = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final pad = MediaQuery.of(context).padding;
    const double scale = 0.42;
    final miniW = size.width * scale, miniH = size.height * scale;
    final mini = _shownMini;
    // Positioned must sit directly in the overlay, so the fade/zoom wraps the content, not the Positioned.
    return ValueListenableBuilder<Offset>(
          valueListenable: ViceFinderFloat._pos,
          builder: (context, p, _) {
            final pos = p.dx < 0
                ? Offset(size.width - miniW - 10, size.height - miniH - pad.bottom - 90)
                : p;
            final web = _web(context);
            if (!mini) {
              return Positioned.fill(
                child: ValueListenableBuilder<bool>(
                  valueListenable: ViceFinderFloat._hidden,
                  builder: (_, hidden, child) => IgnorePointer(ignoring: hidden, child: Opacity(opacity: hidden ? 0 : 1, child: child)),
                  child: _animated(Material(
                  color: const Color(0xFF0c0c0e),
                  child: Column(
                    children: [
                      ValueListenableBuilder<bool>(
                        valueListenable: ViceFinderFloat._pageFs,
                        builder: (context, fs, _) => fs
                            ? const SizedBox.shrink()
                            : Container(
                                color: const Color(0xFF141417),
                                padding: EdgeInsets.only(top: pad.top),
                                child: SizedBox(
                                  height: 44,
                                  child: Row(
                                    children: [
                                      TextButton.icon(
                                        onPressed: ViceFinderFloat.minimizeSmart,
                                        icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white),
                                        label: const Text('Minimize', style: TextStyle(color: Colors.white)),
                                      ),
                                      const Spacer(),
                                      IconButton(
                                        tooltip: 'Reload',
                                        icon: const Icon(Icons.refresh, color: Colors.white),
                                        onPressed: () => ViceFinderFloat._web?.reload(),
                                      ),
                                      IconButton(
                                        tooltip: 'Close',
                                        icon: const Icon(Icons.close, color: Colors.white),
                                        onPressed: ViceFinderFloat.close,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                      ),
                      Expanded(child: web),
                    ],
                  ),
                ))),
              );
            }
            // minimized: the same page, scaled down, draggable; tap = expand
            return Positioned(
              left: pos.dx.clamp(0.0, size.width - miniW),
              top: pos.dy.clamp(pad.top, size.height - miniH - pad.bottom),
              width: miniW,
              height: miniH,
              child: _animated(GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _miniTap,
                onPanUpdate: (d) => ViceFinderFloat._pos.value = Offset(
                  (pos.dx + d.delta.dx).clamp(0.0, size.width - miniW),
                  (pos.dy + d.delta.dy).clamp(pad.top, size.height - miniH - pad.bottom),
                ),
                child: Material(
                  elevation: 12,
                  borderRadius: BorderRadius.circular(14),
                  color: const Color(0xFF0c0c0e),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      OverflowBox(
                        alignment: Alignment.topLeft,
                        minWidth: size.width,
                        maxWidth: size.width,
                        minHeight: size.height,
                        maxHeight: size.height,
                        child: Transform.scale(
                          scale: scale,
                          alignment: Alignment.topLeft,
                          child: SizedBox(
                            width: size.width,
                            height: size.height - (pad.top > 0 ? 0 : 0),
                            child: AbsorbPointer(child: web),
                          ),
                        ),
                      ),
                      Positioned.fill(
                        child: IgnorePointer(
                          ignoring: !_controls,
                          child: AnimatedOpacity(
                            opacity: _controls ? 1 : 0,
                            duration: const Duration(milliseconds: 140),
                            curve: Curves.easeOut,
                            child: Container(
                              color: Colors.black38,
                              child: Center(
                                child: GestureDetector(
                                  onTap: () {
                                    ViceFinderFloat.togglePlay();
                                    final gen = ++_hideGen;
                                    Future<void>.delayed(const Duration(milliseconds: 1800), () {
                                      if (mounted && gen == _hideGen) setState(() => _controls = false);
                                    });
                                  },
                                  child: ValueListenableBuilder<bool>(
                                    valueListenable: ViceFinderFloat._paused,
                                    builder: (context, paused, _) => Container(
                                      width: 52,
                                      height: 52,
                                      decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle),
                                      child: Icon(paused ? Icons.play_arrow_rounded : Icons.pause_rounded, color: Colors.white, size: 34),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 2,
                        top: 2,
                        child: GestureDetector(
                          onTap: ViceFinderFloat.close,
                          child: Container(
                            width: 26,
                            height: 26,
                            decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle),
                            child: const Icon(Icons.close, size: 16, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )),
            );
          },
    );
  }

  late final Animation<double> _opacity = CurvedAnimation(parent: _fade, curve: Curves.easeOut);
  late final Animation<double> _zoom = Tween<double>(begin: 0.96, end: 1).animate(_opacity);

  Widget _animated(Widget child) => FadeTransition(opacity: _opacity, child: ScaleTransition(scale: _zoom, child: child));

  Widget _web(BuildContext context) => _FinderWeb(key: _webKey, url: url);
  static final GlobalKey _webKey = GlobalKey();
}

class _FinderWeb extends StatelessWidget {
  const _FinderWeb({super.key, required this.url});
  final String url;

  @override
  Widget build(BuildContext context) {
    return InAppWebView(
      gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
        Factory<OneSequenceGestureRecognizer>(() => EagerGestureRecognizer()),
      },
      initialUrlRequest: URLRequest(url: WebUri(url)),
      initialSettings: InAppWebViewSettings(
        javaScriptEnabled: true,
        mediaPlaybackRequiresUserGesture: false,
        allowsInlineMediaPlayback: true,
        allowsBackForwardNavigationGestures: false,
        disallowOverScroll: true,
        enableViewportScale: false,
        transparentBackground: false,
        isInspectable: false,
        cacheEnabled: false,
        clearCache: true,
      ),
      onWebViewCreated: (c) {
        ViceFinderFloat._web = c;
        c.addJavaScriptHandler(
          handlerName: 'viceNative',
          callback: (args) {
            if (args.isEmpty) return null;
            final t = args.length > 1 && args[1] is num ? (args[1] as num).toDouble() : 0.0;
            ViceFinderFloat._queue = [];
            ViceFinderFloat.openNative(args[0].toString(), t);
            return null;
          },
        );
        c.addJavaScriptHandler(
          handlerName: 'viceQueue',
          callback: (args) {
            if (args.isEmpty || args[0] is! List) return null;
            ViceFinderFloat._queue = (args[0] as List).map((e) => e.toString()).toList();
            ViceFinderFloat._qLikes = (args.length > 1 && args[1] is List) ? (args[1] as List).map((e) => (e is num) ? e.toInt() : 0).toList() : [];
            ViceFinderFloat._qi = 0;
            if (ViceFinderFloat._queue.isNotEmpty) ViceFinderFloat.openNative(ViceFinderFloat._queue[0], 0);
            return null;
          },
        );
        c.addJavaScriptHandler(
          handlerName: 'viceFinderBack',
          callback: (args) {
            ViceFinderFloat.minimize();
            return null;
          },
        );
        c.addJavaScriptHandler(
          handlerName: 'viceFullscreen',
          callback: (args) {
            final on = args.isNotEmpty && args.first == true;
            ViceFinderFloat._pageFs.value = on;
            SystemChrome.setEnabledSystemUIMode(on ? SystemUiMode.immersiveSticky : SystemUiMode.edgeToEdge);
            return null;
          },
        );
      },
    );
  }
}
