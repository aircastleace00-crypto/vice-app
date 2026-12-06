import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'saved_search_page.dart';
import 'vice_browser_host.dart';
import 'vice_browser_page.dart';
import 'vice_lights_page.dart';
import 'vice_saved_hub.dart';
import 'vice_videos_page.dart';

/// ONE list of Vice tools, used by the Tools page AND by the home screen (which shows the 4 most used).
class ViceToolDef {
  const ViceToolDef(this.id, this.icon, this.title, this.subtitle, this.open, {this.url});
  final String id;
  final IconData icon;
  final String title;
  final String subtitle;
  final void Function(BuildContext context) open;
  final String? url;
}

class ViceTools {
  static void _push(BuildContext c, Widget w) => Navigator.of(c).push(MaterialPageRoute<void>(builder: (_) => w));

  /// In the order they are shown on the Tools page (also the order used on home until you have used some).
  static final List<ViceToolDef> all = [
    ViceToolDef('videos', Icons.video_library, 'Videos', 'Your library and StreamRecorder in one place. Search, add, play, scrub', (c) => _push(c, const ViceSavedVideosHub(initialSide: 1))),
    ViceToolDef('saved', Icons.bookmarks_outlined, 'Saved search', 'X, LPSG and TikTok saves, by words or meaning', (c) => _push(c, const ViceSavedVideosHub(initialSide: 0))),
    ViceToolDef('lights', Icons.lightbulb_outline, 'Lights', 'Desk, moon lamps and more, through the RM4 remote', (c) => _push(c, const ViceLightsPage())),
    ViceToolDef('goon', Icons.tab, 'Goon', 'Private organizer: tabs that keep your place, saved lists, alias finder', (c) => _push(c, const ViceBrowserPage(url: 'https://vice.tailc49f8c.ts.net:8458/', kiosk: true))),
  ];

  static const _prefix = 'vice_tool_uses_';

  static Future<void> used(String id) async {
    try {
      final p = await SharedPreferences.getInstance();
      await p.setInt('$_prefix$id', (p.getInt('$_prefix$id') ?? 0) + 1);
    } catch (_) {}
  }

  /// The 4 most-used tools (ties keep the Tools page order).
  static Future<List<ViceToolDef>> top(int n) async {
    final counts = <String, int>{};
    try {
      final p = await SharedPreferences.getInstance();
      for (final t in all) {
        counts[t.id] = p.getInt('$_prefix${t.id}') ?? 0;
      }
    } catch (_) {}
    final idx = {for (var i = 0; i < all.length; i++) all[i].id: i};
    final l = List<ViceToolDef>.of(all)..sort((a, b) => (counts[b.id] ?? 0) != (counts[a.id] ?? 0) ? (counts[b.id] ?? 0).compareTo(counts[a.id] ?? 0) : idx[a.id]!.compareTo(idx[b.id]!));
    return l.take(n).toList();
  }
}
