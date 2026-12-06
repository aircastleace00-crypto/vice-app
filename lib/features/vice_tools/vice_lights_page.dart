import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import "vice_style.dart";
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

const _lightsBase = 'https://vice.tailc49f8c.ts.net:8461';

/// Remote-control page for the lights that have no Wi-Fi: it sends the IR buttons learned on the RM4 Mini.
/// The list of rooms and buttons comes from the server, so new buttons show up without a new build.
/// IR gives no reply, so "sent" means the RM4 transmitted, not that the light changed.
class ViceLightsPage extends StatefulWidget {
  const ViceLightsPage({super.key});

  @override
  State<ViceLightsPage> createState() => _ViceLightsPageState();
}

class _ViceLightsPageState extends State<ViceLightsPage> {
  Map<String, Set<String>> _devices = {};
  String? _error;
  bool _loading = true;
  String _status = '';
  Timer? _statusTimer;
  Timer? _repeat;

  static const _order = ['Desk lights', 'Moon lamps', 'Bathroom'];

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _statusTimer?.cancel();
    _repeat?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final r = await http.get(Uri.parse('$_lightsBase/api/state?t=${DateTime.now().millisecondsSinceEpoch}')).timeout(const Duration(seconds: 8));
      if (r.statusCode != 200) throw 'The server answered ${r.statusCode}';
      final d = (jsonDecode(r.body)['devices'] as Map<String, dynamic>);
      final out = <String, Set<String>>{};
      d.forEach((room, buttons) {
        final learned = <String>{};
        (buttons as Map<String, dynamic>).forEach((b, v) {
          if ((v as Map<String, dynamic>)['learned'] == true) learned.add(b);
        });
        if (learned.isNotEmpty) out[room] = learned;
      });
      if (!mounted) return;
      setState(() {
        _devices = out;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not reach the remote. Check that the server is on.';
        _loading = false;
      });
    }
  }

  void _say(String s) {
    _statusTimer?.cancel();
    setState(() => _status = s);
    _statusTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) setState(() => _status = '');
    });
  }

  Future<bool> _send(String room, String button, {int times = 2, bool quiet = false}) async {
    HapticFeedback.selectionClick();
    try {
      final r = await http
          .post(Uri.parse('$_lightsBase/api/test'),
              headers: {'Content-Type': 'application/json'}, body: jsonEncode({'device': room, 'name': button, 'times': times}))
          .timeout(const Duration(seconds: 10));
      final ok = r.statusCode == 200 && jsonDecode(r.body)['result'] == 'ok';
      if (!quiet) _say(ok ? '${_pretty(button)} sent to $room' : 'Could not reach the remote');
      return ok;
    } catch (_) {
      if (!quiet) _say('Could not reach the remote');
      return false;
    }
  }

  Future<void> _allOff() async {
    HapticFeedback.mediumImpact();
    var failed = false;
    for (final room in _devices.keys) {
      final off = _find(room, 'OFF');
      if (off == null) continue;
      if (!await _send(room, off, quiet: true)) failed = true;
      await Future<void>.delayed(const Duration(milliseconds: 250));
    }
    _say(failed ? 'Some did not respond' : 'All off sent');
  }

  String? _find(String room, String wanted) {
    for (final b in _devices[room] ?? <String>{}) {
      if (b.toLowerCase() == wanted.toLowerCase()) return b;
    }
    return null;
  }

  String _pretty(String b) => b.isEmpty ? b : b[0] + b.substring(1).toLowerCase();

  IconData _roomIcon(String room) {
    final r = room.toLowerCase();
    if (r.contains('moon')) return Icons.nightlight_outlined;
    if (r.contains('desk')) return Icons.desk_outlined;
    if (r.contains('bath')) return Icons.bathtub_outlined;
    return Icons.lightbulb_outline;
  }

  Color? _swatch(String b) {
    switch (b.toLowerCase()) {
      case 'red':
        return const Color(0xFFFF453A);
      case 'green':
        return const Color(0xFF30D158);
      case 'blue':
        return const Color(0xFF0A84FF);
      case 'yellow':
        return const Color(0xFFFFD60A);
      case 'orange':
        return const Color(0xFFFF9F0A);
      case 'purple':
        return const Color(0xFFBF5AF2);
      case 'w (white)':
      case 'white':
        return const Color(0xFFF2F2F7);
    }
    return null;
  }

  static const _basic = {'on', 'off', 'brightness up', 'brightness down'};

  @override
  Widget build(BuildContext context) {
    final rooms = _devices.keys.toList()
      ..sort((a, b) {
        final ia = _order.indexOf(a), ib = _order.indexOf(b);
        return (ia < 0 ? 99 : ia).compareTo(ib < 0 ? 99 : ib);
      });
    return Scaffold(
      backgroundColor: VC.bg,
      appBar: AppBar(
        backgroundColor: VC.bg,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Text('Lights', style: TextStyle(fontWeight: FontWeight.w600)),
        actions: [IconButton(icon: const Icon(Icons.refresh, size: 20), onPressed: _load)],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator(strokeWidth: 2))
          : _error != null
              ? Center(
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Text(_error!, style: const TextStyle(color: Colors.white60)),
                    const SizedBox(height: 12),
                    TextButton(onPressed: _load, child: const Text('Try again')),
                  ]),
                )
              : Stack(children: [
                  ListView(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 110),
                    children: [
                      _allOffButton(),
                      const SizedBox(height: 14),
                      for (final room in rooms) ...[_roomCard(room), const SizedBox(height: 14)],
                      if (rooms.isEmpty) const Padding(padding: EdgeInsets.all(24), child: Text('No buttons learned yet.', style: TextStyle(color: Colors.white54))),
                    ],
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 28,
                    child: IgnorePointer(
                      child: AnimatedOpacity(
                        opacity: _status.isEmpty ? 0 : 1,
                        duration: const Duration(milliseconds: 180),
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(color: VC.surface3, borderRadius: BorderRadius.circular(20)),
                            child: Text(_status, style: const TextStyle(fontSize: 13, color: Colors.white70)),
                          ),
                        ),
                      ),
                    ),
                  ),
                ]),
    );
  }

  Widget _allOffButton() {
    return GestureDetector(
      onTap: _allOff,
      child: Container(
        height: 52,
        decoration: BoxDecoration(color: VC.surface, borderRadius: BorderRadius.circular(16)),
        child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.power_settings_new, size: 18, color: Colors.white70),
          SizedBox(width: 8),
          Text('All off', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.white70)),
        ]),
      ),
    );
  }

  Widget _roomCard(String room) {
    final on = _find(room, 'ON'), off = _find(room, 'OFF');
    final up = _find(room, 'Brightness up'), down = _find(room, 'Brightness down');
    final extras = (_devices[room] ?? <String>{}).where((b) => !_basic.contains(b.toLowerCase())).toList();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: VC.surface, borderRadius: BorderRadius.circular(22)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(_roomIcon(room), size: 20, color: Colors.white54),
          const SizedBox(width: 10),
          Text(room, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
        ]),
        const SizedBox(height: 14),
        Row(children: [
          if (on != null) Expanded(child: _pill('On', Icons.wb_sunny_outlined, () => _send(room, on), filled: true)),
          if (on != null && off != null) const SizedBox(width: 10),
          if (off != null) Expanded(child: _pill('Off', Icons.power_settings_new, () => _send(room, off))),
        ]),
        if (up != null || down != null) ...[
          const SizedBox(height: 10),
          Row(children: [
            if (down != null) Expanded(child: _hold(Icons.remove, 'Dimmer', () => _send(room, down, times: 1, quiet: true), () => _say('Dimmer sent to $room'))),
            if (up != null && down != null) const SizedBox(width: 10),
            if (up != null) Expanded(child: _hold(Icons.add, 'Brighter', () => _send(room, up, times: 1, quiet: true), () => _say('Brighter sent to $room'))),
          ]),
        ],
        if (extras.isNotEmpty) ...[
          const SizedBox(height: 16),
          Wrap(spacing: 12, runSpacing: 12, children: [for (final b in extras) _extra(room, b)]),
        ],
      ]),
    );
  }

  Widget _pill(String label, IconData icon, VoidCallback onTap, {bool filled = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 54,
        decoration: BoxDecoration(
          color: filled ? VC.accent : VC.surface2,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 18, color: filled ? Colors.white : Colors.white70),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: filled ? Colors.white : Colors.white70)),
        ]),
      ),
    );
  }

  /// Tap sends once; press and hold keeps sending every 0.45 s until released.
  Widget _hold(IconData icon, String label, Future<bool> Function() send, VoidCallback done) {
    return GestureDetector(
      onTap: () async {
        if (await send()) {
          done();
        } else {
          _say('Could not reach the remote');
        }
      },
      onLongPressStart: (_) {
        _repeat?.cancel();
        send();
        _repeat = Timer.periodic(const Duration(milliseconds: 450), (_) => send());
      },
      onLongPressEnd: (_) {
        _repeat?.cancel();
        done();
      },
      onLongPressCancel: () => _repeat?.cancel(),
      child: Container(
        height: 46,
        decoration: BoxDecoration(color: VC.surface2, borderRadius: BorderRadius.circular(14)),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 18, color: Colors.white60),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 14, color: Colors.white60)),
        ]),
      ),
    );
  }

  Widget _extra(String room, String b) {
    final c = _swatch(b);
    final isRainbow = b.toLowerCase().contains('rainbow');
    if (c != null || isRainbow) {
      return GestureDetector(
        onTap: () => _send(room, b),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: isRainbow ? null : c,
              gradient: isRainbow
                  ? const SweepGradient(colors: [Color(0xFFFF453A), Color(0xFFFFD60A), Color(0xFF30D158), Color(0xFF0A84FF), Color(0xFFBF5AF2), Color(0xFFFF453A)])
                  : null,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white12, width: 1),
            ),
          ),
          const SizedBox(height: 5),
          Text(_pretty(b.replaceAll(' (white)', '')), style: const TextStyle(fontSize: 11, color: Colors.white54)),
        ]),
      );
    }
    return GestureDetector(
      onTap: () => _send(room, b),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(color: VC.surface2, borderRadius: BorderRadius.circular(14)),
        child: Text(_pretty(b), style: const TextStyle(fontSize: 13, color: Colors.white70)),
      ),
    );
  }
}
