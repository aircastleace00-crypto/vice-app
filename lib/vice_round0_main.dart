// Screenshot harness (simulator only): shows one screen at a time; the screen name is read from /tmp/vice_shot_screen.txt every second.
import "shared/theme/app_theme.dart";
import "l10n/conduit_localizations.dart";
import "shared/theme/tweakcn_themes.dart";
import 'dart:async';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import "package:flutter/material.dart" as fm show Theme, ThemeData, ColorScheme, Brightness;
import "package:flutter_localizations/flutter_localizations.dart" as fl;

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
    localizationsDelegates: [...conduitLocalizationsDelegates, ...fl.GlobalMaterialLocalizations.delegates],
    supportedLocales: const [Locale('en')],
    theme: AppTheme.dark(TweakcnThemes.vice),
    builder: (c, child) => Stack(fit: StackFit.passthrough, children: [fm.Theme(data: fm.ThemeData(useMaterial3: true, brightness: fm.Brightness.dark, scaffoldBackgroundColor: const Color(0xFF141418), colorScheme: const fm.ColorScheme.dark(primary: Color(0xFF6A34D0), onPrimary: Color(0xFFFFFFFF), secondary: Color(0xFFB890FF), onSecondary: Color(0xFF14111A), secondaryContainer: Color(0xFF2A1F44), onSecondaryContainer: Color(0xFFE6DCFF), primaryContainer: Color(0xFF43189A), onPrimaryContainer: Color(0xFFFFFFFF), surface: Color(0xFF141418), onSurface: Color(0xFFECECF1), surfaceContainerHighest: Color(0xFF22222A), outline: Color(0xFF2B2B34))), child: child!), const Positioned(top: 0, left: 0, right: 0, height: 320, child: IgnorePointer(child: DecoratedBox(decoration: BoxDecoration(gradient: RadialGradient(center: Alignment(-1.0, -1.0), radius: .95, colors: [Color(0x556A34D0), Color(0x00141418)])))))]),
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
