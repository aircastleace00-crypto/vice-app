import 'package:material_ui/material_ui.dart';

/// Router footer: `*Answered by MODEL via PROVIDER | Quick mode | ...*`
class ViceReplyMeta {
  const ViceReplyMeta(this.model, this.via, this.parts);
  final String model;
  final String via;
  final List<String> parts;
}

class ViceReplyParse {
  const ViceReplyParse(this.text, this.meta);
  final String text;
  final ViceReplyMeta? meta;

  static final RegExp _re = RegExp(
    r'\n*\*Answered by (.+?) via (.+?)((?: \| [^|*]+)+)\*\s*$',
  );

  static ViceReplyParse parse(String content) {
    final m = _re.firstMatch(content);
    if (m == null) return ViceReplyParse(content, null);
    final parts = m
        .group(3)!
        .split('|')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    return ViceReplyParse(
      content.substring(0, m.start),
      ViceReplyMeta(m.group(1)!.trim(), m.group(2)!.trim(), parts),
    );
  }
}

/// Small chips under a reply: model via provider, mode, check/fallback info.
class ViceReplyChips extends StatelessWidget {
  const ViceReplyChips({super.key, required this.meta});
  final ViceReplyMeta meta;

  static final RegExp _ok =
      RegExp(r'^check(ed)? (ok|pass)|verified|✓', caseSensitive: false);
  static final RegExp _fb = RegExp(r'fallback', caseSensitive: false);
  static final RegExp _noFb = RegExp(r'no fallback', caseSensitive: false);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final base = Theme.of(context).textTheme.labelSmall;

    Widget chip(List<InlineSpan> spans, {Color? color}) {
      final c = color ?? cs.onSurface.withValues(alpha: 0.65);
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: c.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: c.withValues(alpha: 0.25), width: 0.5),
        ),
        child: Text.rich(
          TextSpan(style: base?.copyWith(color: c), children: spans),
        ),
      );
    }

    final chips = <Widget>[
      chip([
        TextSpan(
          text: meta.model,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        TextSpan(text: ' via ${meta.via}'),
      ]),
      for (final p in meta.parts)
        chip(
          [TextSpan(text: p)],
          color: _ok.hasMatch(p)
              ? const Color(0xFFF1F1F4)
              : (_fb.hasMatch(p) && !_noFb.hasMatch(p))
                  ? const Color(0xFFF1F1F4)
                  : null,
        ),
    ];
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Wrap(spacing: 6, runSpacing: 6, children: chips),
    );
  }
}
