// Screenshot harness (simulator only): shows one screen at a time; the screen name is read from /tmp/vice_shot_screen.txt every second.
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'features/chat/widgets/vice_thinking.dart';
import 'features/vice_tools/vice_browser_page.dart';
import 'features/vice_tools/vice_logo.dart';
import 'features/vice_tools/vice_native_player.dart';
import 'features/vice_tools/vice_tools_page.dart';
import 'features/vice_tools/vice_videos_page.dart';
import 'features/vice_tools/vice_welcome.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    supportedLocales: const [Locale('en')],
    theme: ThemeData(brightness: Brightness.dark, useMaterial3: true, scaffoldBackgroundColor: const Color(0xFF0B0B10), colorScheme: const ColorScheme.dark(primary: Color(0xFFE8825A))),
    home: const _Shots(),
  ));
}

class _Shots extends StatefulWidget {
  const _Shots();
  @override
  State<_Shots> createState() => _ShotsState();
}

class _ShotsState extends State<_Shots> {
  String _s = '';
  Timer? _t;
  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 1), (_) {
      try {
        final v = File('/tmp/vice_shot_screen.txt').readAsStringSync().trim();
        if (v != _s) setState(() => _s = v);
      } catch (_) {}
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    switch (_s) {
      case 'library':
        return ViceVideosPage(key: ValueKey(_s));
      case 'sr':
        return ViceVideosPage(key: ValueKey(_s), initialTab: 1);
      case 'tools':
        return const ViceToolsPage();
      case 'home':
        return Scaffold(body: SafeArea(child: Center(child: SingleChildScrollView(child: ViceWelcome(onPrompt: (_) async {})))));
      case 'browser':
        return const ViceBrowserPage(adBlock: true);
      case 'thinking':
        return const Scaffold(body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [ViceThinking(size: 48), SizedBox(height: 30), ViceLogo(size: 48, animate: false)])));
      case 'player':
        return Scaffold(body: ViceNativePlayer(id: File('/tmp/vice_shot_vid.txt').readAsStringSync().trim(), onClose: (_) {}));
      default:
        return const Scaffold(body: Center(child: Text('waiting')));
    }
  }
}
