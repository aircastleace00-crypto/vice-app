import 'dart:async';
import 'package:material_ui/material_ui.dart';

/// The router hides job progress in the reply as `<!--vice-step:START|label-->`.
/// This strips every marker and keeps the latest one, so the chat shows ONE
/// updating status line (with a timer) instead of a growing list of steps.
class ViceStepParse {
  const ViceStepParse(this.text, this.label, this.startEpoch, this.waiting);
  final String text;
  final String? label;
  final int? startEpoch;

  /// True when a marker exists and no real answer text has arrived after it.
  final bool waiting;

  static final RegExp _re = RegExp(r'<!--vice-step:(\d+)\|(.*?)-->', dotAll: true);

  static ViceStepParse parse(String content) {
    if (!content.contains('<!--vice-step:')) {
      return ViceStepParse(content, null, null, false);
    }
    final ms = _re.allMatches(content).toList();
    if (ms.isEmpty) return ViceStepParse(content, null, null, false);
    final last = ms.last;
    final cleaned = content.replaceAll(_re, '');
    final after = content.substring(last.end).trim();
    // A trailing partial marker (still streaming in) is never shown as text.
    final partial = cleaned.indexOf('<!--vice-step:');
    final text = partial >= 0 ? cleaned.substring(0, partial) : cleaned;
    return ViceStepParse(
      text.trimLeft(),
      last.group(2)!.trim(),
      int.tryParse(last.group(1)!),
      after.isEmpty,
    );
  }
}

/// One line: shimmering label + elapsed seconds, updated in place.
class ViceStatusLine extends StatefulWidget {
  const ViceStatusLine({super.key, required this.label, this.startEpoch});
  final String label;
  final int? startEpoch;

  @override
  State<ViceStatusLine> createState() => _ViceStatusLineState();
}

class _ViceStatusLineState extends State<ViceStatusLine>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  Timer? _t;
  late final DateTime _seen;

  @override
  void initState() {
    super.initState();
    _seen = DateTime.now();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat();
    _t = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    _c.dispose();
    super.dispose();
  }

  String _elapsed() {
    var s = DateTime.now().difference(_seen).inSeconds;
    final e = widget.startEpoch;
    if (e != null) {
      final d = DateTime.now().millisecondsSinceEpoch ~/ 1000 - e;
      if (d >= 0 && d < 36000) s = d;
    }
    if (s < 60) return '${s}s';
    return '${s ~/ 60}m ${s % 60}s';
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final base = cs.onSurface.withValues(alpha: 0.45);
    final hi = cs.onSurface.withValues(alpha: 0.95);
    final style = Theme.of(context).textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final x = _c.value * 2.4 - 0.7;
          return ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (r) => LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [base, hi, base],
              stops: [
                (x - 0.25).clamp(0.0, 1.0),
                x.clamp(0.0, 1.0),
                (x + 0.25).clamp(0.0, 1.0),
              ],
            ).createShader(r),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: Text(
                '${widget.label}  ·  ${_elapsed()}',
                key: ValueKey(widget.label),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: style?.copyWith(fontWeight: FontWeight.w500),
              ),
            ),
          );
        },
      ),
    );
  }
}
