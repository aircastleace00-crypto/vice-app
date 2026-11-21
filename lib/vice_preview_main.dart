import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'features/chat/widgets/vice_choices_card.dart';
import 'features/vice_tools/vice_logo.dart';
import 'features/vice_tools/vice_mode_switch.dart';
import 'features/vice_tools/vice_sidebar.dart';
import 'features/vice_tools/vice_tools_page.dart';
import 'features/vice_tools/vice_welcome.dart';

/// Preview harness: shows Vice's new screens with fake data, cycling every few seconds, so they can be screenshotted without logging in.
void main() {
  runApp(const _PreviewApp());
}

ThemeData _theme() {
  final base = ColorScheme.fromSeed(seedColor: const Color(0xFFE8825A), brightness: Brightness.dark);
  final cs = base.copyWith(
    surface: const Color(0xFF0E0E10),
    surfaceContainerLow: const Color(0xFF141417),
    surfaceContainerHighest: const Color(0xFF1F1F24),
    onSurface: const Color(0xFFECECF1),
    onSurfaceVariant: const Color(0xFF9A9AA6),
    outline: const Color(0xFF34343C),
    outlineVariant: const Color(0xFF2A2A31),
    primary: const Color(0xFFE8825A),
    onPrimary: const Color(0xFF1A0E08),
    error: const Color(0xFFFF6B6B),
  );
  return ThemeData(useMaterial3: true, colorScheme: cs, scaffoldBackgroundColor: cs.surface, brightness: Brightness.dark);
}

class _PreviewApp extends StatelessWidget {
  const _PreviewApp();
  @override
  Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner: false, theme: _theme(), home: const _Carousel());
}

class _Carousel extends StatefulWidget {
  const _Carousel();
  @override
  State<_Carousel> createState() => _CarouselState();
}

class _CarouselState extends State<_Carousel> {
  int _i = 0;
  ViceMode _mode = ViceMode.auto;
  Timer? _t;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    _t = Timer.periodic(const Duration(seconds: 7), (_) => setState(() => _i = (_i + 1) % 5));
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  List<ViceChatRow> get _chats {
    final now = DateTime.now();
    return [
      ViceChatRow(id: '1', title: 'Hi', updated: now, running: true),
      ViceChatRow(id: '2', title: 'Saving Twitter Video', updated: now.subtract(const Duration(hours: 2)), pinned: true),
      ViceChatRow(id: '3', title: 'https://x.com/leofficial69/status/21198184337', updated: now.subtract(const Duration(hours: 3))),
      ViceChatRow(id: '4', title: 'Twitter Video Dubbing', updated: now.subtract(const Duration(days: 1))),
      ViceChatRow(id: '5', title: 'Forum Video Scraping', updated: now.subtract(const Duration(days: 1, hours: 2))),
      ViceChatRow(id: '6', title: "What's next in the roadmap?", updated: now.subtract(const Duration(days: 3))),
      ViceChatRow(id: '7', title: 'Vice Assistant Overview', updated: now.subtract(const Duration(days: 12))),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final noop = ViceSidebarActions(
      onNewChat: () {}, onSearch: () {}, onOpenChat: (_) {}, onPin: (_) {}, onRename: (_) {}, onArchive: (_) {}, onTools: () {},
    );
    final choices = ViceChoicesParse.parse(
      'x<!--vice-choices:{"round":1,"questions":[{"n":1,"topic":"A","q":"How should the page authenticate to your Drive?","options":["OAuth token stored on server","Service account JSON","API key (read-only)"],"recommended":"OAuth token stored on server"},{"n":2,"topic":"A","q":"Which folder has the videos?","options":["Root folder","Specific folder ID"],"recommended":"Specific folder ID"}]}-->',
    );
    final screens = <Widget>[
      ViceSidebar(chats: _chats, actions: noop, modelCount: 17, activeChatId: '1'),
      Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Center(child: SingleChildScrollView(child: ViceWelcome(onPrompt: (_) async {}))),
          ),
        ),
      ),
      Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(child: ViceLogo(size: 96)),
                const SizedBox(height: 40),
                const Text('Mode switch', style: TextStyle(fontSize: 18)),
                const SizedBox(height: 12),
                Center(child: ViceModeSwitch(value: _mode, onChanged: (m) => setState(() => _mode = m))),
              ],
            ),
          ),
        ),
      ),
      Scaffold(body: SafeArea(child: Padding(padding: const EdgeInsets.all(16), child: SingleChildScrollView(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('A few quick questions so the plan fits what you want (round 1).', style: TextStyle(fontSize: 15)),
        ViceChoicesCard(questions: choices.questions, onSubmit: (_) async {}, enabled: true),
      ]))))),
      const ViceToolsPage(),
    ];
    // Cycle the mode switch too so the highlight animation is visible in a screenshot sequence.
    return AnimatedSwitcher(duration: const Duration(milliseconds: 300), child: KeyedSubtree(key: ValueKey(_i), child: screens[_i]));
  }
}
