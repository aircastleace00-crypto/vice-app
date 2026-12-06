import 'package:material_ui/material_ui.dart';

enum ViceMode { auto, quick, deep }

extension ViceModeX on ViceMode {
  String get label => switch (this) { ViceMode.auto => 'Auto', ViceMode.quick => 'Quick', ViceMode.deep => 'Deep' };

  /// The Vice router model each mode talks to (same mapping as the Vice web UI).
  String get modelId => switch (this) { ViceMode.auto => 'vice', ViceMode.quick => 'vice-quick', ViceMode.deep => 'vice-research' };
}

/// Auto | Quick | Deep pill switch with a sliding highlight.
class ViceModeSwitch extends StatelessWidget {
  const ViceModeSwitch({super.key, required this.value, required this.onChanged});

  final ViceMode value;
  final ValueChanged<ViceMode> onChanged;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    const w = 66.0;
    const h = 34.0;
    return Container(
      width: w * 3 + 8,
      height: h + 6,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: Stack(
        children: [
          AnimatedPositioned(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            left: ViceMode.values.indexOf(value) * w,
            width: w,
            height: h,
            child: Container(
              decoration: BoxDecoration(
                color: cs.surface,
                borderRadius: BorderRadius.circular(17),
                border: Border.all(color: const Color(0xFFF1F1F4).withValues(alpha: 0.5)),
                boxShadow: [BoxShadow(color: const Color(0xFF5A28C0).withValues(alpha: 0.25), blurRadius: 10, spreadRadius: -3)],
              ),
            ),
          ),
          Row(
            children: [
              for (final m in ViceMode.values)
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onChanged(m),
                  child: SizedBox(
                    width: w,
                    height: h,
                    child: Center(
                      child: AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 200),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: m == value ? FontWeight.w600 : FontWeight.w400,
                          color: m == value ? cs.onSurface : cs.onSurfaceVariant,
                        ),
                        child: Text(m.label),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
