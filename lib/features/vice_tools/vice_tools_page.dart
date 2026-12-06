import 'package:flutter/material.dart';

import '../../shared/services/navigation_service.dart';
import 'vice_browser_host.dart';
import 'vice_browser_page.dart';
import 'vice_menus.dart';
import 'vice_style.dart';
import 'vice_tool_list.dart';
import 'vice_yt_shell.dart';

/// Menu tab (YouTube "You" style): a plain list of every Vice tool plus settings. Hold a row for the link menu.
class ViceToolsPage extends StatelessWidget {
  const ViceToolsPage({super.key});

  void _web(BuildContext c, String url) => Navigator.of(c).push(MaterialPageRoute<void>(builder: (_) => ViceBrowserPage(url: url, kiosk: true)));

  @override
  Widget build(BuildContext context) {
    Widget icon(IconData i) => Container(width: 40, height: 40, decoration: const BoxDecoration(color: VC.surface2, shape: BoxShape.circle), child: Icon(i, color: VC.text, size: 22));
    final rows = <Widget>[
      for (final t in ViceTools.all)
        viceLinkMenu(
          onOpen: () { ViceTools.used(t.id); t.open(context); },
          url: t.url,
          shareText: t.url ?? t.title,
          child: ViceTile(title: t.title == 'Saved search' ? 'Finds' : t.title, subtitle: t.subtitle, leading: icon(t.icon), trailing: const Icon(Icons.chevron_right_rounded, color: VC.faint), onTap: () { ViceTools.used(t.id); t.open(context); }),
        ),
      ViceTile(title: 'Browser', subtitle: 'Ad-blocked tabs that keep your place', leading: icon(Icons.public_rounded), onTap: () => ViceBrowserHost.open()),
      ViceTile(title: 'Torrents', subtitle: 'Add and watch progress', leading: icon(Icons.download_rounded), onTap: () => _web(context, 'https://vice.tailc49f8c.ts.net:8477/')),
      ViceTile(title: 'Vice Fix', subtitle: 'Report an app problem', leading: icon(Icons.build_circle_outlined), onTap: () => _web(context, 'https://vice.tailc49f8c.ts.net:8471/')),
      const Divider(color: VC.divider, height: 24),
      ViceTile(title: 'Settings', subtitle: 'Account, chat, appearance, server', leading: icon(Icons.settings_outlined), onTap: () { ViceYt.go(0); NavigationService.router.push(Routes.profile); }),
    ];
    return Scaffold(
      backgroundColor: VC.bg,
      body: Column(children: [
        const ViceTopBar(title: 'Menu'),
        Expanded(child: ListView(padding: const EdgeInsets.only(bottom: 100), children: rows)),
      ]),
    );
  }
}
