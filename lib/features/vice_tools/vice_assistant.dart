import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../shared/services/navigation_service.dart';

/// A small chat bubble that floats over every screen of the app. Tap it and a chat panel opens over what you are
/// looking at (not full screen); talk to Vice from there: ask questions, ask for changes. Drag the bubble anywhere.
/// It talks to the server's /api/assistant/chat, which is the same Vice brain as the chat tab (Auto / Claude / Codex / Gemini).
class ViceAssistant {
  ViceAssistant._();

  static const String base = 'https://vice.tailc49f8c.ts.net:8449';
  static OverlayEntry? _entry;
  static Timer? _timer;
  static bool installed = false;

  /// pages can set this so Vice knows where you are ("StreamRecorder, recording of yurnboi")
  static String screen = '';
  static final GlobalKey shotKey = GlobalKey();
  static String? lastShot;
  static String videoId = '';
  static double Function()? videoPos;

  /// a small JPEG of what the app shows right now (Flutter parts only; the video picture comes from the server)
  static Future<String?> _shot() async {
    try {
      final ro = shotKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (ro == null) return null;
      final img = await ro.toImage(pixelRatio: 0.6);
      final bd = await img.toByteData(format: ui.ImageByteFormat.png);
      return bd == null ? null : base64Encode(bd.buffer.asUint8List());
    } catch (_) {
      return null;
    }
  }

  static Future<String?> hotlineShot() => _shot();

  static final ValueNotifier<bool> open = ValueNotifier<bool>(false);
  static final ValueNotifier<int> unread = ValueNotifier<int>(0);
  static final ValueNotifier<int> tick = ValueNotifier<int>(0);
  static final List<_Msg> msgs = [];
  static String model = 'vice';
  static String status = '';
  static bool busy = false;
  static http.Client? _client;
  static Offset bubble = const Offset(-1, -1);
  static bool dragging = false;

  static Future<void> install() async {
    if (installed) return;
    installed = true;
    try {
      final p = await SharedPreferences.getInstance();
      model = p.getString('vice_asst_model') ?? 'vice';
      final raw = p.getString('vice_asst_msgs');
      if (raw != null) {
        for (final m in (jsonDecode(raw) as List)) {
          msgs.add(_Msg(m['r'] as String, m['t'] as String, foot: m['f'] as String?));
        }
      }
      final bx = p.getDouble('vice_asst_bx'), by = p.getDouble('vice_asst_by');
      if (bx != null && by != null) bubble = Offset(bx, by);
    } catch (_) {}
    _timer = Timer.periodic(const Duration(milliseconds: 1500), (_) => _ensure());
    _ensure();
  }

  // keeps the bubble on top of whatever screen / player was opened after it
  static void _ensure() {
    final ov = NavigationService.navigator?.overlay;
    if (ov == null) return;
    if (_entry == null) {
      _entry = OverlayEntry(builder: (_) => const _AssistantLayer());
      ov.insert(_entry!);
      return;
    }
    if (!open.value && !dragging && !busy) {
      _entry!.remove();
      ov.insert(_entry!);
    }
  }

  static Future<void> _save() async {
    try {
      final p = await SharedPreferences.getInstance();
      final keep = msgs.length > 40 ? msgs.sublist(msgs.length - 40) : msgs;
      await p.setString('vice_asst_msgs', jsonEncode([for (final m in keep) {'r': m.role, 't': m.text, 'f': m.foot}]));
      await p.setString('vice_asst_model', model);
    } catch (_) {}
  }

  static Future<void> savePos() async {
    try {
      final p = await SharedPreferences.getInstance();
      await p.setDouble('vice_asst_bx', bubble.dx);
      await p.setDouble('vice_asst_by', bubble.dy);
    } catch (_) {}
  }

  static void clear() {
    cancel();
    msgs.clear();
    status = '';
    _save();
    tick.value++;
  }

  static void cancel() {
    _client?.close();
    _client = null;
    busy = false;
    status = '';
    tick.value++;
  }

  static String _clean(String raw) {
    var t = raw.replaceAll(RegExp(r'<!--.*?-->', dotAll: true), '');
    return t.trim();
  }

  static Future<void> send(String text) async {
    final t = text.trim();
    if (t.isEmpty || busy) return;
    msgs.add(_Msg('user', t));
    final reply = _Msg('assistant', '');
    msgs.add(reply);
    busy = true;
    status = 'Thinking';
    tick.value++;
    final history = <Map<String, String>>[
      for (final m in msgs.where((m) => m != reply && m.text.trim().isNotEmpty).toList().reversed.take(14).toList().reversed) {'role': m.role, 'content': m.text}
    ];
    final shot = lastShot ?? await _shot();
    lastShot = null;
    final client = http.Client();
    _client = client;
    final started = DateTime.now();
    try {
      final req = http.Request('POST', Uri.parse('$base/api/assistant/chat'))
        ..headers['Content-Type'] = 'application/json'
        ..body = jsonEncode({'messages': history, 'model': model, 'screen': screen, 'image': shot, 'image_type': 'png', if (videoId.isNotEmpty) 'video': {'id': videoId, 't': videoPos?.call() ?? 0}});
      final resp = await client.send(req).timeout(const Duration(seconds: 60));
      if (resp.statusCode != 200) throw Exception('Vice answered ${resp.statusCode}');
      var raw = '';
      var buf = '';
      await for (final chunk in resp.stream.transform(utf8.decoder)) {
        buf += chunk;
        final lines = buf.split('\n');
        buf = lines.removeLast();
        for (final line in lines) {
          if (!line.startsWith('data:')) continue;
          final d = line.substring(5).trim();
          if (d == '[DONE]' || d.isEmpty) continue;
          try {
            final j = jsonDecode(d) as Map<String, dynamic>;
            final delta = ((j['choices'] as List?)?.first as Map?)?['delta'] as Map?;
            final c = delta?['content'];
            if (c is String) raw += c;
          } catch (_) {}
        }
        final step = RegExp(r'<!--vice-step:\d*\|([^>]*?)-->').allMatches(raw).lastOrNull;
        if (step != null) status = step.group(1)!.trim();
        var shown = _clean(raw);
        String? foot;
        final i = shown.lastIndexOf('\n\n*Answered by');
        if (i >= 0) {
          foot = shown.substring(i).replaceAll('*', '').trim();
          shown = shown.substring(0, i).trim();
        }
        reply.text = shown;
        reply.foot = foot;
        if (shown.isNotEmpty) status = '';
        tick.value++;
      }
      if (reply.text.isEmpty) reply.text = 'Done.';
      if (!open.value) unread.value++;
    } catch (e) {
      if (_client != null) {
        reply.text = reply.text.isEmpty ? 'Could not reach Vice (${e.toString().replaceAll("Exception: ", "")}). Check that Tailscale is on.' : reply.text;
      } else if (reply.text.isEmpty) {
        reply.text = 'Stopped.';
      }
    }
    client.close();
    if (_client == client) _client = null;
    busy = false;
    status = '';
    final took = DateTime.now().difference(started).inSeconds;
    if (took > 25 && reply.foot == null) reply.foot = 'took ${took}s';
    _save();
    tick.value++;
  }
}

class _Msg {
  _Msg(this.role, this.text, {this.foot});
  final String role;
  String text;
  String? foot;
}

class _AssistantLayer extends StatefulWidget {
  const _AssistantLayer();

  @override
  State<_AssistantLayer> createState() => _AssistantLayerState();
}

class _AssistantLayerState extends State<_AssistantLayer> {
  static const accent = Color(0xFF5A28C0);
  static const panelBg = Color(0xF2101018);
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    ViceAssistant.tick.addListener(_changed);
    ViceAssistant.open.addListener(_changed);
    ViceAssistant.unread.addListener(_changed);
  }

  @override
  void dispose() {
    ViceAssistant.tick.removeListener(_changed);
    ViceAssistant.open.removeListener(_changed);
    ViceAssistant.unread.removeListener(_changed);
    _input.dispose();
    _scroll.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _changed() {
    if (!mounted) return;
    setState(() {});
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) _scroll.animateTo(_scroll.position.maxScrollExtent, duration: const Duration(milliseconds: 160), curve: Curves.easeOut);
    });
  }

  void _openPanel() {
    HapticFeedback.selectionClick();
    ViceAssistant.unread.value = 0;
    ViceAssistant._shot().then((v) => ViceAssistant.lastShot = v);
    ViceAssistant.open.value = true;
  }

  void _closePanel() {
    FocusManager.instance.primaryFocus?.unfocus();
    ViceAssistant.open.value = false;
  }

  void _submit() {
    final t = _input.text;
    if (t.trim().isEmpty) return;
    _input.clear();
    ViceAssistant.send(t);
  }

  static const _models = <(String, String)>[('vice', 'Auto'), ('vice-claude', 'Claude'), ('vice-codex', 'Codex'), ('vice-gemini', 'Gemini')];

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final size = mq.size;
    final kb = mq.viewInsets.bottom;
    final isOpen = ViceAssistant.open.value;
    return Stack(children: [
      if (isOpen) _panel(mq, size, kb) else _bubble(mq, size),
    ]);
  }

  Widget _bubble(MediaQueryData mq, Size size) {
    const d = 50.0;
    var p = ViceAssistant.bubble;
    if (p.dx < 0) p = Offset(size.width - d - 12, size.height - mq.padding.bottom - 150);
    p = Offset(p.dx.clamp(4.0, size.width - d - 4).toDouble(), p.dy.clamp(mq.padding.top + 4, size.height - d - mq.padding.bottom - 4).toDouble());
    final unread = ViceAssistant.unread.value > 0;
    return Positioned(
      left: p.dx,
      top: p.dy,
      child: GestureDetector(
        onTap: _openPanel,
        onPanStart: (_) => ViceAssistant.dragging = true,
        onPanUpdate: (u) => setState(() => ViceAssistant.bubble = Offset(p.dx + u.delta.dx, p.dy + u.delta.dy)),
        onPanEnd: (_) {
          ViceAssistant.dragging = false;
          ViceAssistant.savePos();
        },
        child: Opacity(
          opacity: 0.92,
          child: Container(
            width: d,
            height: d,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const RadialGradient(center: Alignment(-0.4, -0.5), radius: 1.1, colors: [Color(0xFF26262E), Color(0xFF14141C)]),
              border: Border.all(color: accent.withValues(alpha: 0.75), width: 1.6),
              boxShadow: const [BoxShadow(color: Color(0x88000000), blurRadius: 12, offset: Offset(0, 4))],
            ),
            child: Stack(alignment: Alignment.center, children: [
              Icon(ViceAssistant.busy ? Icons.more_horiz_rounded : Icons.chat_bubble_rounded, color: accent, size: 23),
              if (unread) Positioned(right: 9, top: 9, child: Container(width: 11, height: 11, decoration: BoxDecoration(color: const Color(0xFFF1F1F4), shape: BoxShape.circle, border: Border.all(color: const Color(0xFF14141C), width: 2)))),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _panel(MediaQueryData mq, Size size, double kb) {
    final w = math.min(size.width - 20, 430.0);
    final bottom = math.max(kb, mq.padding.bottom) + 10;
    final maxH = size.height - bottom - mq.padding.top - 20;
    final h = math.min(maxH, math.max(300.0, size.height * 0.62));
    return Positioned(
      left: (size.width - w) / 2,
      bottom: bottom,
      width: w,
      height: h,
      child: Material(
        color: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            color: panelBg,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0x33FFFFFF)),
            boxShadow: const [BoxShadow(color: Color(0xAA000000), blurRadius: 28, offset: Offset(0, 8))],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(children: [
            _header(),
            const Divider(height: 1, color: Color(0x22FFFFFF)),
            Expanded(child: _messages()),
            _composer(),
          ]),
        ),
      ),
    );
  }

  Widget _header() {
    final cur = _models.firstWhere((m) => m.$1 == ViceAssistant.model, orElse: () => _models.first).$2;
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 8, 6, 8),
      child: Row(children: [
        const Icon(Icons.chat_bubble_rounded, color: accent, size: 18),
        const SizedBox(width: 8),
        const Text('Vice', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16)),
        const SizedBox(width: 10),
        PopupMenuButton<String>(
          color: const Color(0xFF1B1B26),
          onSelected: (v) {
            ViceAssistant.model = v;
            ViceAssistant._save();
            setState(() {});
          },
          itemBuilder: (_) => [for (final m in _models) PopupMenuItem(value: m.$1, child: Text(m.$2, style: TextStyle(color: m.$1 == ViceAssistant.model ? accent : Colors.white)))],
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: const Color(0xFF1B1B26), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFF2A2A38))),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Text(cur, style: const TextStyle(color: Colors.white70, fontSize: 12.5, fontWeight: FontWeight.w700)),
              const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.white54, size: 16),
            ]),
          ),
        ),
        const Spacer(),
        IconButton(visualDensity: VisualDensity.compact, icon: const Icon(Icons.delete_outline_rounded, color: Colors.white38, size: 20), onPressed: ViceAssistant.msgs.isEmpty ? null : ViceAssistant.clear),
        IconButton(visualDensity: VisualDensity.compact, icon: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.white70, size: 26), onPressed: _closePanel),
      ]),
    );
  }

  Widget _messages() {
    final ms = ViceAssistant.msgs;
    if (ms.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(26),
          child: Text('Ask me anything, or tell me what to change or fix in the app.\nI can see which screen you are on.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white38, fontSize: 14, height: 1.4)),
        ),
      );
    }
    return ListView.builder(
      controller: _scroll,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
      itemCount: ms.length,
      itemBuilder: (_, i) => _bubbleFor(ms[i], i == ms.length - 1),
    );
  }

  Widget _bubbleFor(_Msg m, bool last) {
    final me = m.role == 'user';
    final working = !me && last && ViceAssistant.busy && m.text.isEmpty;
    return Align(
      alignment: me ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        constraints: BoxConstraints(maxWidth: math.min(MediaQuery.of(context).size.width - 70, 360)),
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
        decoration: BoxDecoration(
          color: me ? const Color(0xFF26262E) : const Color(0xFF1B1B26),
          borderRadius: BorderRadius.circular(16).copyWith(bottomRight: me ? const Radius.circular(4) : null, bottomLeft: me ? null : const Radius.circular(4)),
        ),
        child: working
            ? Text('${ViceAssistant.status.isEmpty ? 'Thinking' : ViceAssistant.status}…', style: const TextStyle(color: accent, fontSize: 14, fontWeight: FontWeight.w600))
            : Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                SelectableText.rich(_rich(m.text), style: const TextStyle(color: Colors.white, fontSize: 14.5, height: 1.35)),
                if (!me && last && ViceAssistant.busy && ViceAssistant.status.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 6), child: Text('${ViceAssistant.status}…', style: const TextStyle(color: accent, fontSize: 12))),
                if (m.foot != null && m.foot!.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 6), child: Text(m.foot!, style: const TextStyle(color: Colors.white30, fontSize: 10.5))),
              ]),
      ),
    );
  }

  // **bold** and `code`, nothing else
  TextSpan _rich(String t) {
    final spans = <InlineSpan>[];
    final re = RegExp(r'\*\*(.+?)\*\*|`([^`]+)`');
    var i = 0;
    for (final m in re.allMatches(t)) {
      if (m.start > i) spans.add(TextSpan(text: t.substring(i, m.start)));
      if (m.group(1) != null) {
        spans.add(TextSpan(text: m.group(1), style: const TextStyle(fontWeight: FontWeight.w800)));
      } else {
        spans.add(TextSpan(text: m.group(2), style: const TextStyle(fontFamily: 'Menlo', fontSize: 13, color: Color(0xFFF1F1F4))));
      }
      i = m.end;
    }
    if (i < t.length) spans.add(TextSpan(text: t.substring(i)));
    return TextSpan(children: spans);
  }

  Widget _composer() {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 6, 8, 10),
      decoration: const BoxDecoration(border: Border(top: BorderSide(color: Color(0x22FFFFFF)))),
      child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(color: const Color(0xFF1B1B26), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFF2A2A38))),
            child: TextField(
              controller: _input,
              focusNode: _focus,
              minLines: 1,
              maxLines: 4,
              style: const TextStyle(color: Colors.white, fontSize: 15),
              cursorColor: accent,
              textInputAction: TextInputAction.send,
              decoration: const InputDecoration(hintText: 'Message Vice', hintStyle: TextStyle(color: Color(0xFF6B6F85)), border: InputBorder.none, isDense: true, contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 10)),
              onSubmitted: (_) => _submit(),
            ),
          ),
        ),
        const SizedBox(width: 6),
        GestureDetector(
          onTap: ViceAssistant.busy ? ViceAssistant.cancel : _submit,
          child: Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(color: accent, shape: BoxShape.circle),
            child: Icon(ViceAssistant.busy ? Icons.stop_rounded : Icons.arrow_upward_rounded, color: Colors.black, size: 22),
          ),
        ),
      ]),
    );
  }
}
