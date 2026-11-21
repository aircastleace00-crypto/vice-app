import 'vice_finder_float.dart';
import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';

import 'saved_search_page.dart';
import 'vice_menus.dart';
import 'vice_web_page.dart';
import 'vice_browser_page.dart';
import 'video/vice_video_player.dart';
import 'video/vice_clips_page.dart';
import 'video/vice_drive_page.dart';

/// Home for Vice's own tools, so nothing needs a separate app or bookmark.
class ViceToolsPage extends StatelessWidget {
  const ViceToolsPage({super.key});

  static const String _voiceUrl = 'https://vice.tailc49f8c.ts.net:8444/';
  static const String _browserUrl = 'https://vice.tailc49f8c.ts.net:8445/';
  static const String _finderUrl = 'https://vice.tailc49f8c.ts.net:8449/';

  Future<void> _external(String url) => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);

  /// Pick a video from Photos and play it right here in Vice's own player (no share sheet, no VLC).
  /// Every step is shown on screen and reported to the server log (voice server /log) so failures can be seen remotely.
  Future<void> _photosInVice(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final nav = Navigator.of(context);
    void say(String m, [int secs = 4]) {
      messenger.hideCurrentSnackBar();
      messenger.showSnackBar(SnackBar(content: Text(m), duration: Duration(seconds: secs)));
      _remoteLog(m);
    }

    try {
      say('Opening Photos...', 30);
      final v = await ImagePicker().pickVideo(source: ImageSource.gallery);
      if (v == null) {
        say('No video chosen (picker closed)');
        return;
      }
      final f = File(v.path);
      final ok = await f.exists();
      say('Picked ${v.name}: ${ok ? (fileLen(f) / 1048576).toStringAsFixed(1) : "FILE MISSING"} MB, opening player...', 8);
      if (!ok) return;
      await nav.push(MaterialPageRoute<void>(
        builder: (_) => ViceVideoPlayerPage(url: Uri.file(f.path).toString(), title: v.name.isEmpty ? 'Photos video' : v.name, id: 'photos:${v.name}:${fileLen(f)}'),
      ));
      _remoteLog('player closed');
    } catch (e, st) {
      say('Could not open the video: $e', 15);
      _remoteLog('ERR $e $st');
    }
  }

  static void _remoteLog(String m) {
    for (final u in ['https://vice.tailc49f8c.ts.net:8444/log', 'http://100.123.180.107:8101/log']) {
      try {
        final c = HttpClient()..connectionTimeout = const Duration(seconds: 4);
        c.postUrl(Uri.parse(u)).then((r) {
          r.headers.contentType = ContentType.json;
          r.write(jsonEncode({'sid': 'photos', 't': DateTime.now().toIso8601String(), 'm': 'photos-tool v3: $m', 'ua': 'vice-app'}));
          return r.close();
        }).then((r) => c.close()).catchError((_) {});
      } catch (_) {}
    }
  }

  static int fileLen(File f) {
    try {
      return f.lengthSync();
    } catch (_) {
      return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tiles = <_ToolTile>[
      _ToolTile(
        icon: Icons.bookmarks_outlined,
        title: 'Saved search',
        subtitle: 'X, LPSG and TikTok saves, by words or meaning',
        onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const SavedSearchPage())),
      ),
      _ToolTile(
        icon: Icons.play_circle_outline,
        title: 'Drive videos',
        subtitle: 'Your Drive videos, searchable, played here in Vice',
        onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ViceDriveLibraryPage())),
        url: 'http://100.123.180.107:8097/',
      ),
      _ToolTile(
        icon: Icons.video_library_outlined,
        title: 'Photos',
        subtitle: 'Pick a video from your Photos and play it here in Vice',
        onTap: () => _photosInVice(context),
      ),
      _ToolTile(
        icon: Icons.content_cut,
        title: 'Clip finder results',
        subtitle: 'Combined videos and clips from your searches, played in Vice',
        onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ViceClipsPage())),
      ),
      _ToolTile(
        icon: Icons.manage_search,
        title: 'Video finder',
        subtitle: 'Add a video (Photos, Files or a link), type what you want to see, jump through it on a timeline',
        onTap: () => ViceFinderFloat.open(context, '${_finderUrl}?app=1&t=${DateTime.now().millisecondsSinceEpoch}'),
        url: _finderUrl,
      ),
      _ToolTile(
        icon: Icons.alternate_email,
        title: 'X (Twitter)',
        subtitle: 'Your X feed as a full-screen page. Tap a video and it plays in the Vice player with the English voice',
        onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ViceBrowserPage(url: 'https://x.com/home', kiosk: true))),
      ),
      _ToolTile(
        icon: Icons.public,
        title: 'Browser',
        subtitle: 'Browse any website inside Vice. Pages with a video get a Vice button to add it to the Video finder',
        onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ViceBrowserPage())),
      ),
      _ToolTile(
        icon: Icons.language,
        title: 'Vice browser',
        subtitle: 'The remote browser on the server (opens in Safari)',
        onTap: () => _external(_browserUrl),
        url: _browserUrl,
      ),
      _ToolTile(
        icon: Icons.graphic_eq,
        title: 'Live voice',
        subtitle: 'Talk to Vice (opens the voice page)',
        onTap: () => _external(_voiceUrl),
        url: _voiceUrl,
      ),
      _ToolTile(
        icon: Icons.lock_outline,
        title: 'Private library',
        subtitle: 'Hidden saved items, unlocked with Face ID (coming next)',
        onTap: null,
      ),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Tools v8')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: tiles.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) => tiles[i].build(context),
      ),
    );
  }
}

class _ToolTile {
  const _ToolTile({required this.icon, required this.title, required this.subtitle, required this.onTap, this.url});
  final String? url;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final enabled = onTap != null;
    final card = Opacity(
      opacity: enabled ? 1 : 0.5,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: cs.surfaceContainerHighest.withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5)),
          ),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(color: cs.primary.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(14)),
                child: Icon(icon, color: cs.primary),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 3),
                    Text(subtitle, style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant)),
                  ],
                ),
              ),
              if (enabled) Icon(Icons.chevron_right, color: cs.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
    return enabled ? viceLinkMenu(onOpen: onTap!, url: url, shareText: url ?? title, child: card) : card;
  }
}
