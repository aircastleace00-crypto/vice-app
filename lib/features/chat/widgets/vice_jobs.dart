import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:conduit_core/features/chat/providers/chat_providers.dart'
    show chatMessagesProvider, sendMessageWithContainer, stopGenerationProvider;
import 'package:conduit_core/models/chat_message.dart';
import 'package:conduit_core/providers/app_providers.dart'
    show activeConversationProvider;
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'vice_choices_card.dart';
import 'vice_reply_chips.dart';
import 'vice_status_line.dart';

// Main-chat job windows.
//
// The router reports a long task (Claude / Codex / Gemini agent, deep research,
// think lane) inside the ONE reply that is streaming, as hidden
// `<!--vice-step:START|label-->` markers. This file turns those markers into
// small windows above the message box: fading text line, percentage, one-tap
// Stop, a check mark + reply preview when done, tap to expand. Finished jobs go
// to a history list that is never trimmed by hand (only capped at 300 entries).

const Color _kAccent = Color(0xFF43189A);
const Color _kAccentLight = Color(0xFFF1F1F4);
const Color _kCard = Color(0xFF1A1A22);
const Color _kOk = Color(0xFFF1F1F4);

/// A task shows as a window once it has run this long (seconds).
const int kViceJobMinimizeAfterS = 30;

/// One tracked job (one assistant reply that carried step markers).
class ViceJob {
  ViceJob({
    required this.id,
    required this.convId,
    required this.title,
    required this.startMs,
    this.endMs,
    this.state = 'running',
    this.label = 'Starting',
    this.preview = '',
    this.seen = false,
    List<String>? steps,
  }) : steps = steps ?? <String>[];

  final String id;
  String convId;
  String title;
  int startMs;
  int? endMs;

  /// running, done, stopped, failed, away (app was closed while it ran)
  String state;
  String label;
  String preview;

  /// True once the user has dismissed the finished window (it stays in history).
  bool seen;
  bool stopping = false;
  final List<String> steps;

  bool get running => state == 'running';

  int get elapsedS {
    final end = endMs ?? DateTime.now().millisecondsSinceEpoch;
    return math.max(0, (end - startMs) ~/ 1000);
  }

  /// There is no real total, so this is an estimate that climbs and slows
  /// down; it reaches 100 only when the job really finished.
  int get percent {
    if (state == 'done') return 100;
    return math.min(95, (95 * (1 - math.exp(-elapsedS / 150))).round());
  }

  String get elapsedText {
    final s = elapsedS;
    if (s < 60) return '${s}s';
    return '${s ~/ 60}m ${s % 60}s';
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'c': convId,
        't': title,
        's': startMs,
        'e': endMs,
        'st': state,
        'l': label,
        'p': preview,
        'seen': seen,
        'steps': steps,
      };

  static ViceJob? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final id = raw['id'];
    final s = raw['s'];
    if (id is! String || s is! int) return null;
    return ViceJob(
      id: id,
      convId: (raw['c'] ?? '').toString(),
      title: (raw['t'] ?? '').toString(),
      startMs: s,
      endMs: raw['e'] is int ? raw['e'] as int : null,
      state: (raw['st'] ?? 'done').toString(),
      label: (raw['l'] ?? '').toString(),
      preview: (raw['p'] ?? '').toString(),
      seen: raw['seen'] == true,
      steps: [for (final x in (raw['steps'] as List? ?? const [])) x.toString()],
    );
  }
}

/// All jobs seen by the app, saved on the phone so history survives restarts.
class ViceJobStore extends ChangeNotifier {
  ViceJobStore._();
  static final ViceJobStore instance = ViceJobStore._();

  static const _key = 'vice_jobs_v1';
  static const _cap = 300;

  final Map<String, ViceJob> _jobs = {};
  Future<void>? _loading;
  String? _lastConv;
  Timer? _saveTimer;

  /// Newest first.
  List<ViceJob> get all {
    final l = _jobs.values.toList()..sort((a, b) => b.startMs.compareTo(a.startMs));
    return l;
  }

  int get runningCount => _jobs.values.where((j) => j.running).length;

  ViceJob? byId(String id) => _jobs[id];

  Future<void> load() => _loading ??= _load();

  Future<void> _load() async {
    try {
      final p = await SharedPreferences.getInstance();
      final raw = p.getString(_key);
      if (raw != null) {
        for (final x in (jsonDecode(raw) as List)) {
          final j = ViceJob.fromJson(x);
          if (j == null) continue;
          // A job that was running when the app closed may still be running on the server.
          if (j.running) j.state = 'away';
          _jobs.putIfAbsent(j.id, () => j);
        }
      }
    } catch (_) {}
    _poke();
  }

  void _poke() => scheduleMicrotask(notifyListeners);

  void _save() {
    _saveTimer?.cancel();
    _saveTimer = Timer(const Duration(seconds: 2), () async {
      try {
        final p = await SharedPreferences.getInstance();
        final l = all.take(_cap).map((j) => j.toJson()).toList();
        await p.setString(_key, jsonEncode(l));
      } catch (_) {}
    });
  }

  void acknowledge(String id) {
    final j = _jobs[id];
    if (j == null || j.seen) return;
    j.seen = true;
    _save();
    _poke();
  }

  void markStopping(String id) {
    final j = _jobs[id];
    if (j == null) return;
    j.stopping = true;
    j.label = 'Stopping';
    _poke();
  }

  static String _plain(String s) {
    var t = s;
    t = t.replaceAll(RegExp(r'```[\s\S]*?```'), ' ');
    t = t.replaceAllMapped(RegExp(r'!?\[([^\]]*)\]\([^)]*\)'), (m) => m.group(1) ?? '');
    t = t.replaceAll(RegExp(r'[*_`#>]+'), '');
    t = t.replaceAll(RegExp(r'\s+'), ' ').trim();
    return t;
  }

  static String _previewOf(String content) {
    final steps = ViceStepParse.parse(content);
    final reply = ViceReplyParse.parse(steps.text);
    final q = ViceChoicesParse.parse(reply.text);
    final t = _plain(q.text);
    return t.length > 1500 ? '${t.substring(0, 1500)}...' : t;
  }

  static String _titleBefore(List<ChatMessage> msgs, int i) {
    for (var k = i - 1; k >= 0; k--) {
      if (msgs[k].role == 'user') {
        final t = _plain(msgs[k].content);
        if (t.isEmpty) return 'Task';
        return t.length > 70 ? '${t.substring(0, 70)}...' : t;
      }
    }
    return 'Task';
  }

  /// Called whenever the open chat's messages change.
  void sync(String? convId, List<ChatMessage> msgs) {
    if (convId == null) return;
    final full = _lastConv != convId;
    _lastConv = convId;
    var changed = false;
    final from = full ? 0 : math.max(0, msgs.length - 6);
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    for (var i = from; i < msgs.length; i++) {
      final m = msgs[i];
      if (m.role != 'assistant') continue;
      final hasMarker = m.content.contains('<!--vice-step:');
      var job = _jobs[m.id];
      if (!hasMarker && job == null) continue;
      final p = ViceStepParse.parse(m.content);
      // The same run can come back under another message id: match by start time.
      if (job == null && p.startEpoch != null) {
        for (final j in _jobs.values) {
          if (j.convId == convId && j.startMs ~/ 1000 == p.startEpoch && j.id != m.id && !_jobs.containsKey(m.id)) {
            job = j;
            break;
          }
        }
        if (job != null && job.id != m.id) {
          _jobs.remove(job.id);
          final moved = ViceJob(
            id: m.id,
            convId: job.convId,
            title: job.title,
            startMs: job.startMs,
            endMs: job.endMs,
            state: job.state,
            label: job.label,
            preview: job.preview,
            seen: job.seen,
            steps: job.steps,
          )..stopping = job.stopping;
          _jobs[m.id] = moved;
          job = moved;
          changed = true;
        }
      }
      final done = assistantMessageResponseCompleted(m);
      if (job == null) {
        final ts = m.timestamp.millisecondsSinceEpoch;
        // Finished long ago and never seen running: not a job of this session.
        if (done && nowMs - ts > 15 * 60 * 1000) continue;
        job = ViceJob(
          id: m.id,
          convId: convId,
          title: _titleBefore(msgs, i),
          startMs: p.startEpoch != null ? p.startEpoch! * 1000 : ts,
          label: p.label ?? 'Starting',
        );
        _jobs[m.id] = job;
        changed = true;
        if (done) {
          job.state = 'done';
          job.endMs = nowMs;
        }
      }
      if (p.label != null && p.label != job.label && !job.stopping) {
        job.label = p.label!;
        if (job.steps.isEmpty || job.steps.last != job.label) {
          job.steps.add(job.label);
          if (job.steps.length > 40) job.steps.removeAt(0);
        }
        changed = true;
      }
      if (!done) {
        if (job.state != 'running') {
          job.state = 'running';
          job.endMs = null;
          job.seen = false;
          changed = true;
        }
        continue;
      }
      // Finished (or stopped / failed).
      final prev = _previewOf(m.content);
      final failed = m.error != null || RegExp(r'could not do this|Stopped: the task ran longer|Gemini could not do this').hasMatch(m.content);
      final stopped = job.stopping || m.content.contains('Stopped at your request');
      final st = stopped ? 'stopped' : (failed ? 'failed' : 'done');
      if (job.running || job.state == 'away' || job.preview != prev || job.state != st) {
        final wasRunning = job.running || job.state == 'away';
        job.state = st;
        job.endMs ??= nowMs;
        job.preview = prev;
        job.stopping = false;
        if (wasRunning) job.seen = false;
        changed = true;
      }
    }
    if (changed) {
      _save();
      _poke();
    }
  }
}

/// While a job is young the chat keeps the shimmering line; after
/// [kViceJobMinimizeAfterS] seconds it moves into the window above the box.
class ViceInlineStatus extends StatefulWidget {
  const ViceInlineStatus({super.key, required this.label, this.startEpoch});
  final String label;
  final int? startEpoch;

  @override
  State<ViceInlineStatus> createState() => _ViceInlineStatusState();
}

class _ViceInlineStatusState extends State<ViceInlineStatus> {
  Timer? _t;
  late final DateTime _seen = DateTime.now();

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  int _age() {
    final e = widget.startEpoch;
    if (e != null) {
      final d = DateTime.now().millisecondsSinceEpoch ~/ 1000 - e;
      if (d >= 0 && d < 36000) return d;
    }
    return DateTime.now().difference(_seen).inSeconds;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: _age() >= kViceJobMinimizeAfterS
          ? Padding(
              key: const ValueKey('min'),
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.expand_more, size: 18, color: _kAccentLight),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    'Still working. Progress is in the window above the message box.',
                    style: TextStyle(fontSize: 13.5, color: cs.onSurface.withValues(alpha: 0.55)),
                  ),
                ),
              ]),
            )
          : ViceStatusLine(key: const ValueKey('line'), label: widget.label, startEpoch: widget.startEpoch),
    );
  }
}

/// The windows above the composer for the open chat.
class ViceJobDock extends ConsumerStatefulWidget {
  const ViceJobDock({super.key});

  @override
  ConsumerState<ViceJobDock> createState() => _ViceJobDockState();
}

class _ViceJobDockState extends ConsumerState<ViceJobDock> {
  final ViceJobStore _store = ViceJobStore.instance;
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    _store.addListener(_onStore);
    _store.load();
    ref.listenManual(chatMessagesProvider, (_, next) {
      _store.sync(ref.read(activeConversationProvider)?.id, next);
    }, fireImmediately: true);
    ref.listenManual(activeConversationProvider, (_, next) {
      _store.sync(next?.id, ref.read(chatMessagesProvider));
    });
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && _store.runningCount > 0) setState(() {});
    });
  }

  void _onStore() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _tick?.cancel();
    _store.removeListener(_onStore);
    super.dispose();
  }

  Future<void> _stop(ViceJob j) async {
    HapticFeedback.mediumImpact();
    _store.markStopping(j.id);
    // 1) end this phone's stream, 2) tell the router to cancel the agent (the same words he could type).
    ref.read(stopGenerationProvider)();
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    try {
      await sendMessageWithContainer(ProviderScope.containerOf(context, listen: false), 'stop', null);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final conv = ref.watch(activeConversationProvider)?.id;
    final shown = [
      for (final j in _store.all)
        if (j.convId == conv && (j.running ? j.elapsedS >= kViceJobMinimizeAfterS || j.stopping : !j.seen && j.state != 'away')) j,
    ];
    final visible = shown.take(3).toList();
    final more = shown.length - visible.length;
    return AnimatedSize(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
      alignment: Alignment.bottomCenter,
      child: visible.isEmpty
          ? const SizedBox(width: double.infinity)
          : Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 6),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final j in visible)
                    _JobWindow(
                      key: ValueKey('jobwin_${j.id}'),
                      job: j,
                      onStop: () => _stop(j),
                      onOpen: () => ViceJobDetailSheet.show(context, j.id, onStop: () => _stop(j)),
                      onDismiss: () => _store.acknowledge(j.id),
                    ),
                  Row(children: [
                    if (more > 0) Text('+$more more', style: const TextStyle(fontSize: 12.5, color: Colors.white54)),
                    const Spacer(),
                    SizedBox(
                      height: 44,
                      child: TextButton(
                        onPressed: () => ViceJobHistorySheet.show(context),
                        child: const Text('History', style: TextStyle(color: _kAccentLight, fontSize: 13.5)),
                      ),
                    ),
                  ]),
                ],
              ),
            ),
    );
  }
}

class _JobWindow extends StatelessWidget {
  const _JobWindow({super.key, required this.job, required this.onStop, required this.onOpen, required this.onDismiss});
  final ViceJob job;
  final VoidCallback onStop;
  final VoidCallback onOpen;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final j = job;
    final done = !j.running;
    final bad = j.state == 'failed' || j.state == 'stopped';
    final accent = bad ? const Color(0xFFF1F1F4) : (done ? _kOk : _kAccentLight);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
      builder: (context, t, child) => Opacity(opacity: t, child: Transform.translate(offset: Offset(0, 10 * (1 - t)), child: child)),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Material(
          color: _kCard,
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onOpen,
            child: Container(
              constraints: const BoxConstraints(minHeight: 56),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: _kAccent.withValues(alpha: 0.8)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 4, 6),
                    child: Row(children: [
                      SizedBox(
                        width: 28,
                        child: done
                            ? Icon(bad ? Icons.stop_circle_outlined : Icons.check_circle, size: 24, color: accent)
                            : const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2.2, color: _kAccentLight)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(j.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: Colors.white54)),
                          const SizedBox(height: 2),
                          if (done)
                            Text(
                              j.preview.isEmpty ? _doneWord(j) : j.preview,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 14, color: Colors.white),
                            )
                          else
                            _FadingLine(text: j.label),
                        ]),
                      ),
                      const SizedBox(width: 8),
                      Text(done ? _doneWord(j) : '~${j.percent}%  ${j.elapsedText}', style: TextStyle(fontSize: 12.5, color: accent)),
                      SizedBox(
                        width: 44,
                        height: 44,
                        child: IconButton(
                          tooltip: done ? 'Move to history' : 'Stop',
                          onPressed: done ? onDismiss : onStop,
                          icon: Icon(done ? Icons.close : Icons.stop_circle_outlined, color: done ? Colors.white54 : const Color(0xFFF1F1F4)),
                        ),
                      ),
                    ]),
                  ),
                  if (!done)
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(15)),
                      child: LinearProgressIndicator(
                        value: j.percent / 100,
                        minHeight: 3,
                        backgroundColor: _kAccent.withValues(alpha: 0.25),
                        color: _kAccentLight,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String _doneWord(ViceJob j) => switch (j.state) {
      'done' => 'Done',
      'stopped' => 'Stopped',
      'failed' => 'Failed',
      'away' => 'Left running',
      _ => 'Running',
    };

/// One line of live text that cross-fades whenever the step changes and
/// fades out at the right edge.
class _FadingLine extends StatelessWidget {
  const _FadingLine({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 450),
      transitionBuilder: (c, a) => FadeTransition(opacity: a, child: c),
      layoutBuilder: (cur, prev) => Stack(alignment: Alignment.centerLeft, children: [...prev, ?cur]),
      child: ShaderMask(
        key: ValueKey(text),
        blendMode: BlendMode.dstIn,
        shaderCallback: (r) => const LinearGradient(colors: [Colors.white, Colors.white, Color(0x00FFFFFF)], stops: [0, 0.8, 1]).createShader(r),
        child: Text(text, maxLines: 1, softWrap: false, overflow: TextOverflow.clip, style: const TextStyle(fontSize: 14, color: Colors.white)),
      ),
    );
  }
}

/// Tap a window to see all of it.
class ViceJobDetailSheet {
  static Future<void> show(BuildContext context, String id, {VoidCallback? onStop}) {
    final store = ViceJobStore.instance;
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF141418),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
      builder: (ctx) => ListenableBuilder(
        listenable: store,
        builder: (ctx, _) {
          final j = store.byId(id);
          if (j == null) return const SizedBox(height: 120);
          return _DetailBody(job: j, onStop: onStop);
        },
      ),
    );
  }
}

class _DetailBody extends StatefulWidget {
  const _DetailBody({required this.job, this.onStop});
  final ViceJob job;
  final VoidCallback? onStop;

  @override
  State<_DetailBody> createState() => _DetailBodyState();
}

class _DetailBodyState extends State<_DetailBody> {
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && widget.job.running) setState(() {});
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final j = widget.job;
    final maxH = MediaQuery.sizeOf(context).height * 0.8;
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxH),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Container(width: 38, height: 4, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(2)))),
              const SizedBox(height: 14),
              Text(j.title, maxLines: 3, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Text(
                j.running ? 'Working, about ${j.percent}% (estimate), ${j.elapsedText}' : '${_doneWord(j)} after ${j.elapsedText}',
                style: const TextStyle(fontSize: 13.5, color: _kAccentLight),
              ),
              if (j.running) ...[
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(3),
                  child: LinearProgressIndicator(value: j.percent / 100, minHeight: 5, backgroundColor: _kAccent.withValues(alpha: 0.3), color: _kAccentLight),
                ),
              ],
              const SizedBox(height: 12),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    if (!j.running && j.preview.isNotEmpty) Text(j.preview, style: const TextStyle(fontSize: 14.5, height: 1.35)),
                    if (j.steps.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      const Text('STEPS', style: TextStyle(fontSize: 11.5, letterSpacing: 1, color: Colors.white54)),
                      const SizedBox(height: 6),
                      for (final s in j.steps.reversed.take(15)) Padding(padding: const EdgeInsets.only(bottom: 4), child: Text(s, style: const TextStyle(fontSize: 13.5, color: Colors.white70))),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Row(children: [
                if (j.running && widget.onStop != null)
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: FilledButton(
                        style: FilledButton.styleFrom(backgroundColor: const Color(0xFF26262E)),
                        onPressed: () {
                          widget.onStop!();
                          Navigator.of(context).pop();
                        },
                        child: const Text('Stop'),
                      ),
                    ),
                  ),
                if (j.running && widget.onStop != null) const SizedBox(width: 10),
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: FilledButton(
                      style: FilledButton.styleFrom(backgroundColor: _kAccent),
                      onPressed: () {
                        ViceJobStore.instance.acknowledge(j.id);
                        Navigator.of(context).pop();
                      },
                      child: Text(j.running ? 'Keep working' : 'Close'),
                    ),
                  ),
                ),
              ]),
            ],
          ),
        ),
      ),
    );
  }
}

/// Every job ever seen, newest first. Nothing is removed.
class ViceJobHistorySheet {
  static Future<void> show(BuildContext context) {
    final store = ViceJobStore.instance;
    store.load();
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF141418),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
      builder: (ctx) => ListenableBuilder(
        listenable: store,
        builder: (ctx, _) {
          final jobs = store.all;
          return SafeArea(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(ctx).height * 0.8),
              child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                const SizedBox(height: 14),
                Center(child: Container(width: 38, height: 4, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(2)))),
                const Padding(padding: EdgeInsets.fromLTRB(18, 14, 18, 8), child: Text('Jobs', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700))),
                if (jobs.isEmpty)
                  const Padding(padding: EdgeInsets.fromLTRB(18, 8, 18, 28), child: Text('Nothing yet. Long tasks show up here.', style: TextStyle(color: Colors.white54)))
                else
                  Flexible(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: jobs.length,
                      itemBuilder: (c, i) {
                        final j = jobs[i];
                        final col = j.running ? _kAccentLight : (j.state == 'done' ? _kOk : const Color(0xFFF1F1F4));
                        return InkWell(
                          onTap: () => ViceJobDetailSheet.show(ctx, j.id),
                          child: Container(
                            constraints: const BoxConstraints(minHeight: 56),
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                            child: Row(children: [
                              Icon(j.running ? Icons.autorenew : (j.state == 'done' ? Icons.check_circle : Icons.stop_circle_outlined), color: col, size: 22),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text(j.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 15)),
                                  const SizedBox(height: 2),
                                  Text(
                                    j.running ? j.label : (j.preview.isEmpty ? _doneWord(j) : j.preview),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 12.5, color: Colors.white54),
                                  ),
                                ]),
                              ),
                              const SizedBox(width: 8),
                              Text('${_doneWord(j)}\n${_ago(j.startMs)}', textAlign: TextAlign.right, style: TextStyle(fontSize: 11.5, color: col)),
                            ]),
                          ),
                        );
                      },
                    ),
                  ),
                const SizedBox(height: 8),
              ]),
            ),
          );
        },
      ),
    );
  }

  static String _ago(int ms) {
    final d = DateTime.now().difference(DateTime.fromMillisecondsSinceEpoch(ms));
    if (d.inMinutes < 1) return 'just now';
    if (d.inHours < 1) return '${d.inMinutes} min ago';
    if (d.inDays < 1) return '${d.inHours} h ago';
    return '${d.inDays} d ago';
  }
}
