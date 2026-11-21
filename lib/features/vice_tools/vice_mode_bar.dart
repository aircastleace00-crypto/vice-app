import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:conduit_core/providers/app_providers.dart';

import 'vice_mode_switch.dart';

/// Auto | Quick | Deep above the message box. Picks the matching Vice router model (vice, vice-quick, vice-research).
class ViceModeBar extends ConsumerWidget {
  const ViceModeBar({super.key});

  ViceMode _modeFor(String? id) {
    if (id == 'vice-quick') return ViceMode.quick;
    if (id == 'vice-research') return ViceMode.deep;
    return ViceMode.auto;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedModelProvider);
    final models = ref.watch(modelsProvider).maybeWhen(data: (m) => m, orElse: () => const []);
    // Only show when the Vice router models exist on this server.
    final hasVice = models.any((m) => m.id == 'vice');
    if (!hasVice) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Center(
        child: ViceModeSwitch(
          value: _modeFor(selected?.id),
          onChanged: (mode) {
            final match = models.where((m) => m.id == mode.modelId);
            if (match.isEmpty) return;
            ref.read(selectedModelProvider.notifier).set(match.first);
          },
        ),
      ),
    );
  }
}
