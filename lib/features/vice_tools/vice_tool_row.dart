// Row of round tool buttons above the chat (like YouTube/Instagram stories). Always visible, horizontally scrollable.
import 'package:flutter/material.dart';

import '../../shared/services/navigation_service.dart';
import 'vice_browser_host.dart';
import 'vice_browser_page.dart';
import 'vice_lights_page.dart';
import 'vice_style.dart';
import 'vice_yt_shell.dart';

class ViceToolRow extends StatelessWidget {
  const ViceToolRow({super.key});
  static const height = 92.0;

  void _push(Widget w) => NavigationService.navigator?.push(MaterialPageRoute<void>(builder: (_) => w));

  @override
  Widget build(BuildContext context) {
    final items = <(IconData, String, VoidCallback)>[
      (Icons.play_circle_outline_rounded, 'Videos', () => ViceYt.go(1)),
      (Icons.bookmark_border_rounded, 'Finds', () => ViceYt.go(3)),
      (Icons.public_rounded, 'Browser', () => ViceBrowserHost.open()),
      (Icons.lightbulb_outline_rounded, 'Lights', () => _push(const ViceLightsPage())),
      (Icons.tab_rounded, 'Goon', () => _push(const ViceBrowserPage(url: 'https://vice.tailc49f8c.ts.net:8458/', kiosk: true))),
      (Icons.build_circle_outlined, 'Fix', () => _push(const ViceBrowserPage(url: 'https://vice.tailc49f8c.ts.net:8471/', kiosk: true))),
      (Icons.download_rounded, 'Torrents', () => _push(const ViceBrowserPage(url: 'https://vice.tailc49f8c.ts.net:8477/', kiosk: true))),
    ];
    return Material(
      color: VC.bg,
      child: SizedBox(
        height: height,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          itemCount: items.length,
          separatorBuilder: (_, __) => const SizedBox(width: 16),
          itemBuilder: (_, i) => GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: items[i].$3,
            child: SizedBox(
              width: 60,
              child: Column(children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(color: VC.surface2, shape: BoxShape.circle, border: Border.all(color: VC.accent, width: 2)),
                  child: Icon(items[i].$1, color: VC.text, size: 26),
                ),
                const SizedBox(height: 5),
                Text(items[i].$2, maxLines: 1, overflow: TextOverflow.ellipsis, style: VT.meta.copyWith(fontSize: 11.5, color: VC.text)),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
