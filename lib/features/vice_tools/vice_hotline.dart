import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'vice_assistant.dart';

const String _hotApi = 'https://vice.tailc49f8c.ts.net:8471';

/// Hotline: a small button at the top right of every screen. Opens a note box that goes straight to ONE visible
/// Claude Code session on the server (also open in the Claude app). Server-only changes happen at once;
/// app changes pile up until "Push to phone" is tapped.
class ViceHotline extends StatefulWidget {
  const ViceHotline({super.key});
  @override
  State<ViceHotline> createState() => _ViceHotlineState();
}

class _ViceHotlineState extends State<ViceHotline> {
  bool _open = false;
  bool _busy = false;
  String _msg = '';
  String? _shot;
  String? _link;
  bool _alive = false;
  List _pile = [];
  Timer? _poll;
  final _tc = TextEditingController();

  @override
  void dispose() {
    _poll?.cancel();
    _tc.dispose();
    super.dispose();
  }

  Future<Map<String, dynamic>> _req(String path, [Map<String, dynamic>? body]) async {
    final c = HttpClient()..connectionTimeout = const Duration(seconds: 10);
    try {
      final r = body == null ? await c.getUrl(Uri.parse('$_hotApi$path')) : await c.postUrl(Uri.parse('$_hotApi$path'));
      if (body != null) {
        r.headers.contentType = ContentType.json;
        r.add(utf8.encode(jsonEncode(body)));
      }
      final resp = await r.close();
      final txt = await resp.transform(utf8.decoder).join();
      return jsonDecode(txt) as Map<String, dynamic>;
    } finally {
      c.close();
    }
  }

  Future<void> _refresh() async {
    try {
      final s = await _req('/api/hotline/status');
      if (!mounted) return;
      setState(() {
        _alive = s['alive'] == true;
        _link = s['link'] as String?;
        _pile = (s['pile'] as List?) ?? [];
      });
    } catch (_) {}
  }

  Future<void> _toggle() async {
    HapticFeedback.selectionClick();
    if (_open) {
      setState(() => _open = false);
      _poll?.cancel();
      return;
    }
    _shot = await ViceAssistant.hotlineShot();
    if (!mounted) return;
    setState(() => _open = true);
    _refresh();
    _poll = Timer.periodic(const Duration(seconds: 5), (_) => _refresh());
  }

  Future<void> _send() async {
    final t = _tc.text.trim();
    if (t.isEmpty || _busy) return;
    setState(() { _busy = true; _msg = ''; });
    try {
      final r = await _req('/api/hotline/send', {'text': t, 'where': ViceAssistant.screen, if (_shot != null) 'shot': _shot});
      if (r['ok'] == true) {
        _tc.clear();
        _msg = _alive ? 'Sent. Claude has it.' : 'Sent. Starting Claude, this takes about 30 seconds the first time.';
      } else {
        _msg = 'Could not send: ${r['error'] ?? 'unknown'}';
      }
    } catch (e) {
      _msg = 'Could not reach the server.';
    }
    if (mounted) setState(() => _busy = false);
    Future.delayed(const Duration(seconds: 3), _refresh);
  }

  Future<void> _push() async {
    setState(() { _busy = true; _msg = ''; });
    try {
      await _req('/api/hotline/push', {});
      _msg = 'Building and installing now. Keep the phone unlocked on Wi-Fi; the app restarts when it is done (about 5 minutes).';
    } catch (_) {
      _msg = 'Could not reach the server.';
    }
    if (mounted) setState(() => _busy = false);
    Future.delayed(const Duration(seconds: 3), _refresh);
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    if (mq.orientation == Orientation.landscape) return const SizedBox.shrink();
    final top = mq.padding.top;
    const purple = Color(0xFF43189A);
    final btn = Positioned(
      top: top - 16,
      right: 4,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _toggle,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Center(
            child: Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(color: _open ? purple : const Color(0xB3141418), shape: BoxShape.circle, border: Border.all(color: const Color(0xFF5A28C0), width: 1.2), boxShadow: const [BoxShadow(color: Color(0x886A34D0), blurRadius: 14, spreadRadius: 2)]),
              child: Icon(_open ? Icons.close_rounded : Icons.bolt_rounded, size: 16, color: Colors.white),
            ),
          ),
        ),
      ),
    );
    if (!_open) return btn;
    Widget pill(String label, VoidCallback? f, {bool primary = false}) => GestureDetector(
          onTap: f,
          child: Container(
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            alignment: Alignment.center,
            decoration: BoxDecoration(color: primary ? purple : const Color(0xFF22222A), borderRadius: BorderRadius.circular(22), border: Border.all(color: const Color(0xFF2B2B34))),
            child: Text(label, style: TextStyle(color: f == null ? Colors.white38 : Colors.white, fontSize: 14, fontWeight: FontWeight.w700)),
          ),
        );
    final panel = Positioned(
      top: top + 34,
      left: 12,
      right: 12,
      child: Material(
        type: MaterialType.transparency,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: const Color(0xFF1A1A22), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFF43189A))),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Hotline to Claude Code', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text(_alive ? 'Connected. Server changes happen right away; app changes wait for your push. To talk to it directly, open the Claude app, device vice, chat named Vice Hotline.' : 'Not started yet. Your first note starts it.', style: const TextStyle(color: Color(0xFFC9CCDA), fontSize: 12.5)),
            const SizedBox(height: 10),
            TextField(
              controller: _tc,
              minLines: 3,
              maxLines: 6,
              style: const TextStyle(color: Colors.white, fontSize: 15),
              cursorColor: const Color(0xFF5A28C0),
              decoration: InputDecoration(
                hintText: 'What do you want changed or done?',
                hintStyle: const TextStyle(color: Colors.white38),
                filled: true,
                fillColor: const Color(0xFF141418),
                contentPadding: const EdgeInsets.all(12),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, children: [
              pill(_busy ? 'Working...' : 'Send', _busy ? null : _send, primary: true),
              if (_link != null) pill('Open chat in Claude app', () => launchUrl(Uri.parse(_link!), mode: LaunchMode.externalApplication)),
            ]),
            if (_msg.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 10), child: Text(_msg, style: const TextStyle(color: Color(0xFFF1F1F4), fontSize: 13))),
            if (_pile.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text('${_pile.length} app change${_pile.length == 1 ? '' : 's'} waiting for your push:', style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w700)),
              for (final p in _pile) Padding(padding: const EdgeInsets.only(top: 3), child: Text('- ${(p as Map)['text']}', style: const TextStyle(color: Color(0xFFC9CCDA), fontSize: 12.5))),
              const SizedBox(height: 8),
              pill('Push to phone now', _busy ? null : _push, primary: true),
            ],
          ]),
        ),
      ),
    );
    // tapping anywhere outside the panel closes it
    final barrier = Positioned.fill(child: GestureDetector(behavior: HitTestBehavior.opaque, onTap: () { FocusManager.instance.primaryFocus?.unfocus(); _toggle(); }, child: const SizedBox.expand()));
    return Positioned.fill(child: Stack(children: [barrier, panel, btn]));
  }
}
