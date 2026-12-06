import 'dart:convert';

import 'package:material_ui/material_ui.dart';

/// One question from Vice's planning interview.
class ViceChoice {
  const ViceChoice({
    required this.n,
    required this.topic,
    required this.question,
    required this.options,
    required this.recommended,
  });

  final int n;
  final String topic;
  final String question;
  final List<String> options;
  final String recommended;
}

/// The questions Vice hides in an HTML comment at the end of its reply:
/// `<!--vice-choices:{...json...}-->`. Returns the text without the comment and the parsed questions.
class ViceChoicesParse {
  const ViceChoicesParse(this.text, this.questions);
  final String text;
  final List<ViceChoice> questions;

  static final RegExp _re = RegExp(r'<!--vice-choices:(.*?)-->', dotAll: true);

  static ViceChoicesParse parse(String content) {
    final m = _re.firstMatch(content);
    if (m == null) return ViceChoicesParse(content, const []);
    final text = content.replaceFirst(_re, '').trimRight();
    try {
      final data = jsonDecode(m.group(1)!.replaceAll('- -', '--')) as Map<String, dynamic>;
      final qs = <ViceChoice>[];
      for (final raw in (data['questions'] as List? ?? const [])) {
        final q = raw as Map<String, dynamic>;
        qs.add(ViceChoice(
          n: (q['n'] as num?)?.toInt() ?? qs.length + 1,
          topic: (q['topic'] ?? '').toString(),
          question: (q['q'] ?? '').toString(),
          options: [for (final o in (q['options'] as List? ?? const [])) o.toString()],
          recommended: (q['recommended'] ?? '').toString(),
        ));
      }
      return ViceChoicesParse(text, qs);
    } catch (_) {
      return ViceChoicesParse(text, const []);
    }
  }
}

/// Tap-to-answer card: pick an option per question, or type your own in "Other", then send all answers at once.
class ViceChoicesCard extends StatefulWidget {
  const ViceChoicesCard({
    super.key,
    required this.questions,
    required this.onSubmit,
    required this.enabled,
  });

  final List<ViceChoice> questions;
  final Future<void> Function(String reply) onSubmit;
  final bool enabled;

  @override
  State<ViceChoicesCard> createState() => _ViceChoicesCardState();
}

class _ViceChoicesCardState extends State<ViceChoicesCard> {
  final Map<int, String> _picked = {};
  final Map<int, TextEditingController> _other = {};
  final Set<int> _otherOpen = {};
  bool _sent = false;

  @override
  void dispose() {
    for (final c in _other.values) {
      c.dispose();
    }
    super.dispose();
  }

  String _answerFor(ViceChoice q) {
    if (_otherOpen.contains(q.n)) {
      final t = _other[q.n]?.text.trim() ?? '';
      if (t.isNotEmpty) return t;
    }
    return _picked[q.n] ?? '';
  }

  bool get _ready => widget.questions.every((q) => _answerFor(q).isNotEmpty);

  Future<void> _send(String reply) async {
    if (_sent || !widget.enabled) return;
    setState(() => _sent = true);
    await widget.onSubmit(reply);
  }

  Future<void> _sendPicked() => _send(
        [for (final q in widget.questions) '${q.n}. ${_answerFor(q)}'].join('\n'),
      );

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final active = widget.enabled && !_sent;
    final children = <Widget>[];
    for (final q in widget.questions) {
      children.add(Padding(
        padding: const EdgeInsets.only(top: 14, bottom: 6),
        child: Text(
          q.question,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
      ));
      final chips = <Widget>[
        for (final o in q.options)
          _chip(
            context,
            label: o,
            selected: !_otherOpen.contains(q.n) && _picked[q.n] == o,
            recommended: o == q.recommended,
            onTap: active
                ? () => setState(() {
                      _otherOpen.remove(q.n);
                      _picked[q.n] = o;
                    })
                : null,
          ),
        _chip(
          context,
          label: 'Other…',
          selected: _otherOpen.contains(q.n),
          recommended: false,
          onTap: active ? () => setState(() => _otherOpen.add(q.n)) : null,
        ),
      ];
      children.add(Wrap(spacing: 8, runSpacing: 8, children: chips));
      if (_otherOpen.contains(q.n)) {
        final ctrl = _other.putIfAbsent(q.n, () => TextEditingController());
        children.add(Padding(
          padding: const EdgeInsets.only(top: 8),
          child: TextField(
            controller: ctrl,
            enabled: active,
            minLines: 1,
            maxLines: 4,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Type your own answer',
              isDense: true,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ));
      }
    }
    children.add(const SizedBox(height: 16));
    children.add(Wrap(spacing: 8, runSpacing: 8, children: [
      FilledButton(
        onPressed: active && _ready ? _sendPicked : null,
        child: Text(_sent ? 'Sent' : 'Send answers'),
      ),
      OutlinedButton(
        onPressed: active ? () => _send('recommended') : null,
        child: const Text('Use recommended'),
      ),
      TextButton(
        onPressed: active ? () => _send('skip') : null,
        child: const Text('Skip to plan'),
      ),
    ]));
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 14),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
    );
  }

  Widget _chip(
    BuildContext context, {
    required String label,
    required bool selected,
    required bool recommended,
    required VoidCallback? onTap,
  }) {
    final cs = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? cs.primary : cs.surface.withValues(alpha: 0.0),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? cs.primary : cs.outline.withValues(alpha: recommended ? 0.9 : 0.4),
          ),
        ),
        child: Text(
          recommended && !selected ? '$label  ★' : label,
          style: TextStyle(
            color: selected ? cs.onPrimary : cs.onSurface,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
