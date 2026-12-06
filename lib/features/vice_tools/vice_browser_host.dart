import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show ValueListenable;

import '../../shared/services/navigation_service.dart';
import 'vice_browser_page.dart';

class _Tab {
  _Tab(this.id, this.url);
  final int id;
  final String url;
  String title = '';
  String cur = '';
  final Key key = GlobalKey();
}

/// The Vice browser with tabs. It lives in an overlay on top of the app, so leaving it (X) only hides it:
/// every tab keeps its page, scroll place and playing state. A small floating button (or a swipe in from the right edge)
/// brings it back. Unlimited tabs; past [kSlowTabs] a banner warns it may slow down, with a Close tabs button.
class ViceBrowserHost {
  ViceBrowserHost._();

  static const int kSlowTabs = 8;
  static final List<_Tab> _tabs = [];
  static final ValueNotifier<int> _rev = ValueNotifier<int>(0);
  static final ValueNotifier<bool> shown = ValueNotifier<bool>(false);
  static int _cur = 0;
  static int _nextId = 1;
  static OverlayEntry? _layer; // webviews + toolbar (kept alive, only hidden)
  static OverlayEntry? _jump; // floating button + edge swipe
  static int _suppress = 0; // full-screen things (video player) hide the jump button

  static void suppress(bool on) {
    _suppress = (_suppress + (on ? 1 : -1)).clamp(0, 99);
    _rev.value++;
  }

  static bool get hasTabs => _tabs.isNotEmpty;

  /// Open tab count and a change signal, for the sidebar's Browser entry.
  static int get tabCount => _tabs.length;
  static ValueListenable<int> get changes => _rev;

  /// Open the browser (first time: one tab on Google); [url] opens as a new tab.
  static void open({String? url}) {
    final ov = NavigationService.navigator?.overlay;
    if (ov == null) return;
    if (_tabs.isEmpty || url != null) {
      _tabs.add(_Tab(_nextId++, url ?? 'https://www.google.com/'));
      _cur = _tabs.length - 1;
    }
    if (_layer == null) {
      _layer = OverlayEntry(builder: (_) => const _HostLayer());
      ov.insert(_layer!);
    } else {
      ov.rearrange([_layer!]); // raise above everything opened since, without rebuilding the pages
    }
    _ensureJump(ov);
    shown.value = true;
    _rev.value++;
  }

  static void hide() {
    shown.value = false;
    FocusManager.instance.primaryFocus?.unfocus();
  }

  static void _ensureJump(OverlayState ov) {
    if (_jump != null) {
      _jump!.remove();
    } else {
      _jump = OverlayEntry(builder: (_) => const _JumpLayer());
    }
    ov.insert(_jump!);
  }

  static void _newTab([String? url]) {
    _tabs.add(_Tab(_nextId++, url ?? 'https://www.google.com/'));
    _cur = _tabs.length - 1;
    _rev.value++;
  }

  static void _close(int i) {
    if (i < 0 || i >= _tabs.length) return;
    _tabs.removeAt(i);
    if (_tabs.isEmpty) {
      _cur = 0;
      shown.value = false;
    } else {
      _cur = _cur.clamp(0, _tabs.length - 1);
      if (i < _cur) _cur--;
    }
    _rev.value++;
  }
}

class _HostLayer extends StatelessWidget {
  const _HostLayer();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: ViceBrowserHost.shown,
      builder: (context, shown, _) => Offstage(
        offstage: !shown,
        child: Material(
          color: Colors.black,
          child: ValueListenableBuilder<int>(
            valueListenable: ViceBrowserHost._rev,
            builder: (context, _, __) {
              final tabs = ViceBrowserHost._tabs;
              final cur = ViceBrowserHost._cur.clamp(0, tabs.isEmpty ? 0 : tabs.length - 1);
              return Column(children: [
                Expanded(
                  child: tabs.isEmpty
                      ? const SizedBox.shrink()
                      : IndexedStack(index: cur, children: [
                          for (final t in tabs)
                            ViceBrowserPage(
                              key: t.key,
                              url: t.url,
                              adBlock: true,
                              onClose: ViceBrowserHost.hide,
                              onNewTab: (u) => ViceBrowserHost._newTab(u),
                              onInfo: (u, ti) {
                                var ch = false;
                                if (u.isNotEmpty && u != t.cur) {
                                  t.cur = u;
                                  ch = true;
                                }
                                if (ti.isNotEmpty && ti != t.title) {
                                  t.title = ti;
                                  ch = true;
                                }
                                if (ch) WidgetsBinding.instance.addPostFrameCallback((_) => ViceBrowserHost._rev.value++);
                              },
                            ),
                        ]),
                ),
                if (tabs.length >= ViceBrowserHost.kSlowTabs) const _SlowBanner(),
                const _TabBar(),
              ]);
            },
          ),
        ),
      ),
    );
  }
}

class _SlowBanner extends StatelessWidget {
  const _SlowBanner();
  @override
  Widget build(BuildContext context) => Container(
        color: const Color(0xFF26262E),
        padding: const EdgeInsets.fromLTRB(14, 8, 8, 8),
        child: Row(children: [
          const Icon(Icons.speed, size: 18, color: Color(0xFFF1F1F4)),
          const SizedBox(width: 8),
          Expanded(child: Text('${ViceBrowserHost._tabs.length} tabs open. Vice may slow down.', style: const TextStyle(color: Color(0xFFF1F1F4), fontSize: 13))),
          TextButton(onPressed: () => _closeSheet(context), child: const Text('Close tabs', style: TextStyle(color: Color(0xFFF1F1F4), fontWeight: FontWeight.w700))),
        ]),
      );
}

void _closeSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: const Color(0xFF16161F),
    isScrollControlled: true,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, set) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.of(ctx).size.height * 0.7),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Padding(padding: EdgeInsets.all(14), child: Text('Close tabs', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16))),
            Flexible(
              child: ListView(shrinkWrap: true, children: [
                for (var i = 0; i < ViceBrowserHost._tabs.length; i++)
                  ListTile(
                    dense: true,
                    title: Text(_label(ViceBrowserHost._tabs[i]), maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white)),
                    trailing: IconButton(icon: const Icon(Icons.close, color: Colors.white54), onPressed: () { ViceBrowserHost._close(i); set(() {}); if (ViceBrowserHost._tabs.isEmpty) Navigator.pop(ctx); }),
                  ),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      final keep = ViceBrowserHost._tabs.isEmpty ? null : ViceBrowserHost._tabs[ViceBrowserHost._cur.clamp(0, ViceBrowserHost._tabs.length - 1)];
                      ViceBrowserHost._tabs.removeWhere((t) => t != keep);
                      ViceBrowserHost._cur = 0;
                      ViceBrowserHost._rev.value++;
                      Navigator.pop(ctx);
                    },
                    child: const Text('Close all but this one'),
                  ),
                ),
              ]),
            ),
          ]),
        ),
      ),
    ),
  );
}

String _label(_Tab t) {
  if (t.title.isNotEmpty) return t.title;
  final u = Uri.tryParse(t.cur.isEmpty ? t.url : t.cur);
  return (u?.host.isNotEmpty ?? false) ? u!.host.replaceFirst('www.', '') : 'New tab';
}

class _TabBar extends StatelessWidget {
  const _TabBar();
  @override
  Widget build(BuildContext context) {
    final tabs = ViceBrowserHost._tabs;
    final pad = MediaQuery.of(context).padding.bottom;
    return Container(
      color: const Color(0xFF101018),
      padding: EdgeInsets.fromLTRB(6, 6, 6, 6 + pad),
      child: Row(children: [
        Expanded(
          child: SizedBox(
            height: 36,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: tabs.length,
              itemBuilder: (_, i) {
                final on = i == ViceBrowserHost._cur;
                return GestureDetector(
                  onTap: () {
                    ViceBrowserHost._cur = i;
                    ViceBrowserHost._rev.value++;
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 6),
                    padding: const EdgeInsets.only(left: 12, right: 4),
                    constraints: const BoxConstraints(maxWidth: 160, minWidth: 70),
                    decoration: BoxDecoration(color: on ? const Color(0xFF2A2A3A) : const Color(0xFF1A1A24), borderRadius: BorderRadius.circular(18), border: Border.all(color: on ? const Color(0xFF6B6F85) : Colors.transparent)),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Flexible(child: Text(_label(tabs[i]), maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: on ? Colors.white : Colors.white60, fontSize: 12.5))),
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => ViceBrowserHost._close(i),
                        child: const Padding(padding: EdgeInsets.all(7), child: Icon(Icons.close, size: 14, color: Colors.white54)),
                      ),
                    ]),
                  ),
                );
              },
            ),
          ),
        ),
        IconButton(tooltip: 'New tab', icon: const Icon(Icons.add_circle_outline, color: Colors.white70), onPressed: () => ViceBrowserHost._newTab()),
      ]),
    );
  }
}

/// Small floating button + an invisible strip on the right edge (swipe in) that bring the browser back.
/// Shown only when there are tabs, the browser is hidden, and nothing full screen (the video player) is up.
class _JumpLayer extends StatefulWidget {
  const _JumpLayer();
  @override
  State<_JumpLayer> createState() => _JumpLayerState();
}

class _JumpLayerState extends State<_JumpLayer> {
  double _y = 0.62; // fraction of the screen height
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: ViceBrowserHost.shown,
      builder: (context, shown, _) => ValueListenableBuilder<int>(
        valueListenable: ViceBrowserHost._rev,
        builder: (context, _, __) {
          final land = MediaQuery.of(context).orientation == Orientation.landscape;
          if (shown || !ViceBrowserHost.hasTabs || ViceBrowserHost._suppress > 0 || land) return const SizedBox.shrink();
          final h = MediaQuery.of(context).size.height;
          return Stack(children: [
            Positioned(
              right: 0,
              top: h * 0.15,
              bottom: h * 0.15,
              width: 16,
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onHorizontalDragEnd: (d) {
                  if ((d.primaryVelocity ?? 0) < -200) ViceBrowserHost.open();
                },
              ),
            ),
            Positioned(
              right: 6,
              top: h * _y,
              child: GestureDetector(
                onTap: () => ViceBrowserHost.open(),
                onVerticalDragUpdate: (d) => setState(() => _y = (_y + d.delta.dy / h).clamp(0.12, 0.88)),
                child: Material(
                  color: const Color(0xCC1A1A24),
                  shape: const CircleBorder(side: BorderSide(color: Color(0x55FFFFFF))),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(9),
                    child: Stack(clipBehavior: Clip.none, children: [
                      const Icon(Icons.public, size: 20, color: Colors.white),
                      Positioned(right: -8, top: -8, child: Container(padding: const EdgeInsets.symmetric(horizontal: 4), decoration: BoxDecoration(color: const Color(0xFFF1F1F4), borderRadius: BorderRadius.circular(8)), child: Text('${ViceBrowserHost._tabs.length}', style: const TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.w800)))),
                    ]),
                  ),
                ),
              ),
            ),
          ]);
        },
      ),
    );
  }
}
