import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:conduit_core/features/chat/providers/chat_providers.dart' as chat;
import 'package:conduit_core/models/conversation.dart';
import 'package:conduit_core/providers/app_providers.dart';

import '../../shared/services/navigation_service.dart';
import '../../shared/widgets/sidebar_layout_contract.dart';
import '../navigation/providers/conversation_selection_provider.dart';
import '../navigation/utils/sidebar_create_action.dart';
import '../../shared/utils/conversation_context_menu.dart' show buildConversationActions;
import '../chat/widgets/vice_jobs.dart';
import 'vice_browser_host.dart';
import 'vice_sidebar.dart';
import 'vice_tools_page.dart';

/// Connects [ViceSidebar] to the real app: the conversations list, the active chat, new chat, pin, rename and archive.
class ViceSidebarHost extends ConsumerWidget {
  const ViceSidebarHost({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final convs = ref.watch(conversationsProvider);
    final active = ref.watch(activeConversationProvider);
    final models = ref.watch(modelsProvider);
    final list = convs.maybeWhen(data: (v) => v, orElse: () => const <Conversation>[]);
    final byId = {for (final c in list) c.id: c};

    final rows = [
      for (final c in list)
        if (!c.archived) ViceChatRow(id: c.id, title: c.title, updated: c.updatedAt, pinned: c.pinned),
    ];

    Future<void> open(String id) async {
      final c = byId[id];
      if (c == null) return;
      final result = await ref.read(conversationSelectionProvider.notifier).select(c);
      if (result.disposition == ConversationSelectionDisposition.committed) {
        NavigationService.router.go(Routes.chat);
        if (context.mounted) closeSidebarDrawerIfOverlay(context);
      }
    }

    Future<void> rename(String id) async {
      final c = byId[id];
      if (c == null) return;
      final ctrl = TextEditingController(text: c.title);
      final name = await showDialog<String>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Rename chat'),
          content: TextField(controller: ctrl, autofocus: true, decoration: const InputDecoration(hintText: 'Chat name')),
          actions: [
            TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')),
            FilledButton(onPressed: () => Navigator.of(ctx).pop(ctrl.text.trim()), child: const Text('Save')),
          ],
        ),
      );
      if (name == null || name.isEmpty || name == c.title) return;
      final api = ref.read(apiServiceProvider);
      if (api == null) return;
      try {
        await api.updateConversation(id, title: name);
        ref.read(conversationsProvider.notifier).updateConversationFromRemote(id, (x) => x.copyWith(title: name, updatedAt: DateTime.now()));
      } catch (_) {}
    }

    final actions = ViceSidebarActions(
      onNewChat: () async {
        await chatSidebarCreateAction.run(context, ref);
        if (context.mounted) closeSidebarDrawerIfOverlay(context);
      },
      onSearch: () {},
      onOpenChat: (id) => unawaited(open(id)),
      onPin: (id) => unawaited(chat.pinConversation(ref, id, !(byId[id]?.pinned ?? false))),
      onRename: (id) => unawaited(rename(id)),
      onArchive: (id) => unawaited(chat.archiveConversation(ref, id, true)),
      onTools: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ViceToolsPage())),
      onBrowser: () {
        closeSidebarDrawerIfOverlay(context);
        ViceBrowserHost.open();
      },
      onJobs: () {
        closeSidebarDrawerIfOverlay(context);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final nav = NavigationService.navigator;
          if (nav != null && nav.context.mounted) unawaited(ViceJobHistorySheet.show(nav.context));
        });
      },
    );

    return ViceSidebar(
      chats: rows,
      actions: actions,
      activeChatId: active?.id,
      menuFor: (id) => byId[id] == null ? const [] : buildConversationActions(context: context, ref: ref, conversation: byId[id]),
      modelCount: models.maybeWhen(data: (m) => m.length, orElse: () => null),
    );
  }
}
