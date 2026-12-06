import 'package:material_ui/material_ui.dart';

import '../../shared/utils/conversation_context_menu.dart' show ConduitContextMenu, ConduitContextMenuAction;
import '../chat/widgets/vice_jobs.dart';
import 'vice_browser_host.dart';
import 'vice_logo.dart';

/// Plain data for one chat row (the real app maps its conversations to this).
class ViceChatRow {
  const ViceChatRow({required this.id, required this.title, required this.updated, this.pinned = false, this.running = false});
  final String id;
  final String title;
  final DateTime updated;
  final bool pinned;
  final bool running;
}

class ViceSidebarActions {
  const ViceSidebarActions({
    required this.onNewChat,
    required this.onSearch,
    required this.onOpenChat,
    required this.onPin,
    required this.onRename,
    required this.onArchive,
    required this.onTools,
    this.onBrowser,
    this.onJobs,
  });
  final VoidCallback onNewChat;
  final VoidCallback onSearch;
  final ValueChanged<String> onOpenChat;
  final ValueChanged<String> onPin;
  final ValueChanged<String> onRename;
  final ValueChanged<String> onArchive;
  final VoidCallback onTools;

  /// Opens the Browser (its own app: tabs, ad blocking, Vice player, saved logins).
  final VoidCallback? onBrowser;

  /// Opens the list of finished and running jobs.
  final VoidCallback? onJobs;
}

/// Vice's sidebar: logo + online pill, New chat / Search / Tools, a filter box, chats grouped by day, and a status footer.
class ViceSidebar extends StatefulWidget {
  const ViceSidebar({
    super.key,
    required this.chats,
    required this.actions,
    this.online = true,
    this.modelCount,
    this.activeChatId,
    this.userName = 'Arrington Moore',
    this.userSubtitle = 'vice · Tailscale',
    this.menuFor,
  });

  final List<ViceChatRow> chats;
  final ViceSidebarActions actions;
  final bool online;
  final int? modelCount;
  final String? activeChatId;
  final String userName;
  final String userSubtitle;

  /// Long-press (haptic touch) menu actions for a chat row.
  final List<ConduitContextMenuAction> Function(String chatId)? menuFor;

  @override
  State<ViceSidebar> createState() => _ViceSidebarState();
}

class _ViceSidebarState extends State<ViceSidebar> {
  final TextEditingController _filter = TextEditingController();

  @override
  void dispose() {
    _filter.dispose();
    super.dispose();
  }

  static const _ok = Color(0xFFF1F1F4);

  String _bucket(DateTime d) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(d.year, d.month, d.day);
    final diff = today.difference(day).inDays;
    if (diff <= 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    if (diff < 7) return 'Previous 7 days';
    if (diff < 30) return 'Previous 30 days';
    return 'Older';
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final q = _filter.text.trim().toLowerCase();
    final all = widget.chats.where((c) => q.isEmpty || c.title.toLowerCase().contains(q)).toList()..sort((a, b) => b.updated.compareTo(a.updated));
    final pinned = all.where((c) => c.pinned).toList();
    final groups = <String, List<ViceChatRow>>{};
    for (final c in all.where((c) => !c.pinned)) {
      groups.putIfAbsent(_bucket(c.updated), () => []).add(c);
    }

    return Material(
      color: cs.surfaceContainerLow,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              child: Row(
                children: [
                  const ViceLogo(size: 34),
                  const SizedBox(width: 10),
                  Text('Vice', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: cs.onSurface)),
                  const Spacer(),
                  _pill(
                    context,
                    Row(mainAxisSize: MainAxisSize.min, children: [
                      Container(width: 7, height: 7, decoration: BoxDecoration(color: widget.online ? _ok : cs.error, shape: BoxShape.circle, boxShadow: [BoxShadow(color: (widget.online ? _ok : cs.error).withValues(alpha: 0.6), blurRadius: 6)])),
                      const SizedBox(width: 6),
                      Text(widget.online ? 'online' : 'offline', style: TextStyle(fontSize: 13, color: cs.onSurface)),
                    ]),
                  ),
                ],
              ),
            ),
            if (widget.actions.onBrowser != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 0, 10, 8),
                child: Row(children: [
                  Expanded(child: _appTab(context, Icons.chat_bubble_outline, 'Chat', active: true, onTap: () {})),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ValueListenableBuilder<int>(
                      valueListenable: ViceBrowserHost.changes,
                      builder: (context, _, _) => _appTab(context, Icons.public, 'Browser', active: false, badge: ViceBrowserHost.tabCount, onTap: widget.actions.onBrowser!),
                    ),
                  ),
                ]),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  _navRow(context, Icons.add, 'New chat', primary: true, onTap: widget.actions.onNewChat),
                  _navRow(context, Icons.search, 'Search', onTap: widget.actions.onSearch),
                  _navRow(context, Icons.dashboard_customize_outlined, 'Tools', onTap: widget.actions.onTools),
                  if (widget.actions.onJobs != null)
                    ListenableBuilder(
                      listenable: ViceJobStore.instance,
                      builder: (context, _) => _navRow(context, Icons.history, 'Jobs', badge: ViceJobStore.instance.runningCount, onTap: widget.actions.onJobs!),
                    ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(10, 0, 10, 12),
                children: [
                  if (pinned.isNotEmpty) ...[_section(context, 'Pinned', pinned.length), for (final c in pinned) _SwipeRow(chat: c, active: c.id == widget.activeChatId, actions: widget.actions, menuFor: widget.menuFor)],
                  for (final e in groups.entries) ...[
                    _section(context, e.key, e.value.length),
                    for (final c in e.value) _SwipeRow(chat: c, active: c.id == widget.activeChatId, actions: widget.actions, menuFor: widget.menuFor),
                  ],
                  if (all.isEmpty) Padding(padding: const EdgeInsets.all(24), child: Center(child: Text('No chats found', style: TextStyle(color: cs.onSurfaceVariant)))),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(border: Border(top: BorderSide(color: cs.outlineVariant.withValues(alpha: 0.6)))),
              padding: EdgeInsets.fromLTRB(14, 10, 14, 10 + MediaQuery.paddingOf(context).bottom * 0.5),
              child: Column(
                children: [
                  Row(children: [
                    _pill(context, Row(mainAxisSize: MainAxisSize.min, children: [
                      Container(width: 7, height: 7, decoration: BoxDecoration(color: widget.online ? _ok : cs.error, shape: BoxShape.circle)),
                      const SizedBox(width: 6),
                      Text(widget.online ? 'Connected' : 'Offline', style: const TextStyle(fontSize: 13)),
                    ])),
                    if (widget.modelCount != null) ...[const SizedBox(width: 8), _pill(context, Text('${widget.modelCount} models', style: const TextStyle(fontSize: 13)))],
                  ]),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(shape: BoxShape.circle, color: cs.surfaceContainerHighest, border: Border.all(color: cs.outlineVariant)),
                        child: Text(_initials(widget.userName), style: TextStyle(fontWeight: FontWeight.w600, color: cs.onSurface)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(widget.userName, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
                          Text(widget.userSubtitle, style: TextStyle(fontSize: 12.5, color: cs.onSurfaceVariant)),
                        ]),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _initials(String n) {
    final p = n.trim().split(RegExp(r'\s+')).where((s) => s.isNotEmpty).toList();
    if (p.isEmpty) return '?';
    return (p.first[0] + (p.length > 1 ? p.last[0] : '')).toUpperCase();
  }

  Widget _pill(BuildContext context, Widget child) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), border: Border.all(color: cs.outlineVariant), color: cs.surface.withValues(alpha: 0.4)),
      child: child,
    );
  }

  Widget _section(BuildContext context, String title, int count) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 16, 10, 6),
      child: Row(
        children: [
          Text(title.toUpperCase(), style: TextStyle(fontSize: 11.5, letterSpacing: 1.0, color: cs.onSurfaceVariant.withValues(alpha: 0.8))),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: cs.surfaceContainerHighest),
            child: Text('$count', style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
          ),
        ],
      ),
    );
  }

  Widget _appTab(BuildContext context, IconData icon, String label, {required bool active, int badge = 0, required VoidCallback onTap}) {
    final cs = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: active ? const LinearGradient(colors: [Color(0xFF43189A), Color(0xFF1C1033)]) : null,
          color: active ? null : cs.surfaceContainerHighest.withValues(alpha: 0.5),
          border: Border.all(color: active ? const Color(0xFFF1F1F4).withValues(alpha: 0.5) : cs.outlineVariant.withValues(alpha: 0.6)),
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 19, color: active ? Colors.white : cs.onSurfaceVariant),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(fontSize: 15, fontWeight: active ? FontWeight.w600 : FontWeight.w500, color: active ? Colors.white : cs.onSurface)),
          if (badge > 0) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              decoration: BoxDecoration(color: const Color(0xFFF1F1F4), borderRadius: BorderRadius.circular(9)),
              child: Text('$badge', style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, color: Colors.black)),
            ),
          ],
        ]),
      ),
    );
  }

  Widget _navRow(BuildContext context, IconData icon, String label, {bool primary = false, int badge = 0, required VoidCallback onTap}) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
            color: primary ? cs.surfaceContainerHighest : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: primary ? Border.all(color: cs.outlineVariant) : null,
          ),
          child: Row(children: [
            Icon(icon, size: 20, color: primary ? cs.onSurface : cs.onSurfaceVariant),
            const SizedBox(width: 12),
            Text(label, style: TextStyle(fontSize: 15.5, color: primary ? cs.onSurface : cs.onSurfaceVariant)),
            if (badge > 0) ...[
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
                decoration: BoxDecoration(color: const Color(0xFFF1F1F4), borderRadius: BorderRadius.circular(9)),
                child: Text('$badge running', style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: Colors.black)),
              ),
            ],
          ]),
        ),
      ),
    );
  }
}

/// A chat row: tap to open, swipe left to reveal Pin / Rename / Archive.
class _SwipeRow extends StatefulWidget {
  const _SwipeRow({required this.chat, required this.active, required this.actions, this.menuFor});
  final ViceChatRow chat;
  final bool active;
  final ViceSidebarActions actions;
  final List<ConduitContextMenuAction> Function(String chatId)? menuFor;

  @override
  State<_SwipeRow> createState() => _SwipeRowState();
}

class _SwipeRowState extends State<_SwipeRow> {
  static const double _reveal = 204;
  double _dx = 0;
  bool _dragging = false;

  void _close() => setState(() => _dx = 0);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final c = widget.chat;
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        children: [
          Positioned.fill(
            child: Align(
              alignment: Alignment.centerRight,
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                _action(context, c.pinned ? 'Unpin' : 'Pin', const Color(0xFFA3A3AF), () { _close(); widget.actions.onPin(c.id); }),
                _action(context, 'Rename', const Color(0xFFF1F1F4), () { _close(); widget.actions.onRename(c.id); }),
                _action(context, 'Archive', const Color(0xFF5A28C0), () { _close(); widget.actions.onArchive(c.id); }),
              ]),
            ),
          ),
          _menu(GestureDetector(
            behavior: HitTestBehavior.opaque,
            onHorizontalDragStart: (_) => setState(() => _dragging = true),
            onHorizontalDragUpdate: (d) => setState(() => _dx = (_dx + d.delta.dx).clamp(-_reveal, 0.0)),
            onHorizontalDragEnd: (_) => setState(() {
              _dragging = false;
              _dx = _dx < -_reveal / 2 ? -_reveal : 0;
            }),
            onTap: () => _dx != 0 ? _close() : widget.actions.onOpenChat(c.id),
            child: AnimatedContainer(
              duration: _dragging ? Duration.zero : const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              transform: Matrix4.translationValues(_dx, 0, 0),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                color: widget.active ? cs.surfaceContainerHighest : cs.surfaceContainerLow,
                borderRadius: BorderRadius.circular(12),
                border: widget.active ? Border.all(color: cs.outlineVariant) : null,
              ),
              child: Row(children: [
                if (c.running) ...[Container(width: 7, height: 7, decoration: const BoxDecoration(color: Color(0xFFF1F1F4), shape: BoxShape.circle, boxShadow: [BoxShadow(color: Color(0x99B890FF), blurRadius: 6)])), const SizedBox(width: 8)],
                if (c.pinned) ...[Icon(Icons.push_pin, size: 14, color: cs.onSurfaceVariant), const SizedBox(width: 6)],
                Expanded(child: Text(c.title.isEmpty ? 'New chat' : c.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 15.5, color: widget.active ? cs.onSurface : cs.onSurface.withValues(alpha: 0.85)))),
              ]),
            ),
          )),
        ],
      ),
    );
  }

  Widget _menu(Widget child) {
    final builder = widget.menuFor;
    if (builder == null) return child;
    return ConduitContextMenu(actions: builder(widget.chat.id), child: child);
  }

  Widget _action(BuildContext context, String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(width: 68, alignment: Alignment.center, color: color.withValues(alpha: 0.9), child: Text(label, style: const TextStyle(color: Colors.black, fontSize: 13, fontWeight: FontWeight.w600))),
    );
  }
}
