// YouTube-style bottom tab bar for the whole Vice app (2026-12-06).
// Tabs: Chat, Videos, + (add), Saved, Tools. Sits over every screen except sign-in and the full-size player.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:conduit_core/features/chat/providers/chat_providers.dart' as chat;

import '../../shared/services/navigation_service.dart';
import 'saved_search_page.dart';
import 'vice_native_player.dart';
import 'vice_saved_hub.dart';
import 'vice_style.dart';
import 'vice_tools_page.dart';
import 'vice_videos_page.dart';

class ViceYt {
  /// 0 Chat, 1 Videos, 3 Saved, 4 Tools (2 is the + button)
  static final ValueNotifier<int> tab = ValueNotifier<int>(0);
  /// screens that go full size (browser, player) set this false
  static final ValueNotifier<bool> barVisible = ValueNotifier<bool>(true);

  static bool _isAuth(String p) {
    final s = p.toLowerCase();
    return s.contains('connect') || s.contains('auth') || s.contains('login') || s.contains('splash') || s.contains('server') || s.contains('sso') || s.contains('proxy');
  }

  static String _path() {
    try {
      return NavigationService.router.routerDelegate.currentConfiguration.uri.path;
    } catch (_) {
      return '/';
    }
  }

  static Route<void> _instant(Widget w) => PageRouteBuilder<void>(pageBuilder: (_, __, ___) => w, transitionDuration: Duration.zero, reverseTransitionDuration: Duration.zero);

  /// Bring the chat to the front no matter what is on top (Menu, Videos, browser...). Used after opening or starting a chat.
  static void showChat() {
    final nav = NavigationService.navigator;
    tab.value = 0;
    barVisible.value = true;
    if (nav != null) nav.popUntil((r) => r.isFirst);
    NavigationService.router.go(Routes.chat);
  }

  /// Switch tab: unwind to the chat root, then open the tab's screen without a fixed-time slide.
  static void go(int t) {
    final nav = NavigationService.navigator;
    if (nav == null) return;
    HapticFeedback.selectionClick();
    final same = tab.value == t;
    tab.value = t;
    nav.popUntil((r) => r.isFirst);
    if (t == 0) {
      if (!same) NavigationService.router.go(Routes.chat);
      return;
    }
    switch (t) {
      case 1:
        nav.push(_instant(const ViceSavedVideosHub(initialSide: 1)));
      case 3:
        nav.push(_instant(const ViceSavedVideosHub(initialSide: 0)));
      case 4:
        nav.push(_instant(const ViceToolsPage()));
    }
  }
}

/// Wrap the app's child with the bar and make every screen leave room for it.
class ViceYtShell extends StatelessWidget {
  const ViceYtShell({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    return ValueListenableBuilder<bool>(
      valueListenable: ViceYt.barVisible,
      builder: (_, vis, __) => ValueListenableBuilder<bool>(
        valueListenable: ViceNativePlayer.fullOpen,
        builder: (_, full, __) {
          final show = vis && !full && !ViceYt._isAuth(ViceYt._path());
          final extra = show ? VC.barHeight : 0.0;
          return Stack(fit: StackFit.passthrough, children: [
            MediaQuery(data: mq.copyWith(padding: mq.padding.copyWith(bottom: mq.padding.bottom + extra), viewPadding: mq.viewPadding.copyWith(bottom: mq.viewPadding.bottom + extra)), child: child),
            if (show) const Positioned(left: 0, right: 0, bottom: 0, child: Material(type: MaterialType.transparency, child: ViceBottomBar())),
          ]);
        },
      ),
    );
  }
}

class ViceBottomBar extends StatelessWidget {
  const ViceBottomBar({super.key});

  Widget _tab(int t, IconData off, IconData on, String label, int cur) {
    final sel = cur == t;
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => ViceYt.go(t),
        child: SizedBox(
          height: VC.barHeight,
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(sel ? on : off, size: 25, color: sel ? VC.text : VC.dim),
            const SizedBox(height: 2),
            Text(label, style: VT.tab.copyWith(color: sel ? VC.text : VC.dim)),
          ]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: ViceYt.tab,
      builder: (_, cur, __) => Container(
        decoration: const BoxDecoration(color: VC.bg, border: Border(top: BorderSide(color: VC.divider, width: 0.5))),
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom - VC.barHeight < 0 ? 0 : 0),
        child: SafeArea(
          top: false,
          child: Row(children: [
            _tab(0, Icons.chat_bubble_outline_rounded, Icons.chat_bubble_rounded, 'Chat', cur),
            _tab(1, Icons.play_circle_outline_rounded, Icons.play_circle_rounded, 'Videos', cur),
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _addSheet(context),
                child: SizedBox(height: VC.barHeight, child: Center(child: Container(width: 44, height: 32, decoration: BoxDecoration(color: VC.accent, borderRadius: BorderRadius.circular(16)), child: const Icon(Icons.add_rounded, color: Colors.white, size: 26)))),
              ),
            ),
            _tab(3, Icons.bookmark_border_rounded, Icons.bookmark_rounded, 'Finds', cur),
            _tab(4, Icons.grid_view_rounded, Icons.grid_view_rounded, 'Menu', cur),
          ]),
        ),
      ),
    );
  }

  void _addSheet(BuildContext context) {
    final ctx = NavigationService.context ?? context;
    HapticFeedback.selectionClick();
    viceMenu(ctx, title: 'Create', items: [
      ViceMenuItem(Icons.link_rounded, 'Add a video link or upload', () { ViceYt.go(1); WidgetsBinding.instance.addPostFrameCallback((_) => ViceVideosPage.addHook?.call()); }),
      ViceMenuItem(Icons.add_comment_outlined, 'New chat', () { try { final c = NavigationService.context; if (c != null) chat.startNewChat(ProviderScope.containerOf(c, listen: false)); } catch (_) {} ViceYt.showChat(); }),
    ]);
  }
}
