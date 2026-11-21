import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';

import 'vice_video_player.dart';

const _catalogUrl = 'https://vice.tailc49f8c.ts.net:8448/vice-media/clipfind-out/clips.json';

/// Results of the clip finder: each recording's combined videos first, then every group's separate clips.
/// The list comes from clips.json (rebuilt on the server after each run), so new results show up without a new app build.
/// Everything plays in Vice's own player.
class ViceClipsPage extends StatefulWidget {
  const ViceClipsPage({super.key});

  @override
  State<ViceClipsPage> createState() => _ViceClipsPageState();
}

class _ViceClipsPageState extends State<ViceClipsPage> {
  late Future<List<Map<String, dynamic>>> _future = _load();

  Future<List<Map<String, dynamic>>> _load() async {
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 15);
    try {
      final req = await client.getUrl(Uri.parse('$_catalogUrl?t=${DateTime.now().millisecondsSinceEpoch}'));
      final res = await req.close().timeout(const Duration(seconds: 30));
      if (res.statusCode != 200) {
        throw 'The server answered ${res.statusCode}';
      }
      final body = await res.transform(utf8.decoder).join();
      final data = jsonDecode(body) as Map<String, dynamic>;
      return (data['recordings'] as List<dynamic>).cast<Map<String, dynamic>>();
    } finally {
      client.close();
    }
  }

  void _play(String title, String url) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ViceVideoPlayerPage(url: url, title: title)));
  }

  Widget _thumb(String? url) {
    const w = 112.0;
    const h = 63.0;
    final fallback = Container(
      width: w,
      height: h,
      color: const Color(0xFF2A2A2E),
      child: const Icon(Icons.movie_outlined, color: Colors.white38),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: w,
        height: h,
        child: Stack(
          alignment: Alignment.center,
          fit: StackFit.expand,
          children: [
            if (url == null)
              fallback
            else
              Image.network(
                url,
                fit: BoxFit.cover,
                cacheWidth: 224,
                errorBuilder: (_, _, _) => fallback,
                loadingBuilder: (_, child, progress) => progress == null ? child : fallback,
              ),
            const Center(child: Icon(Icons.play_circle_fill, color: Colors.white70, size: 28)),
          ],
        ),
      ),
    );
  }

  Widget _tile(Map<String, dynamic> v, {String? prefix}) {
    final title = prefix == null ? v['title'] as String : '$prefix ${v['title']}';
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: _thumb(v['thumb'] as String?),
      minLeadingWidth: 112,
      title: Text(v['title'] as String),
      subtitle: Text('${v['mb']} MB'),
      onTap: () => _play(title, v['url'] as String),
    );
  }

  List<Widget> _recording(Map<String, dynamic> rec) {
    final combined = (rec['combined'] as List<dynamic>).cast<Map<String, dynamic>>();
    final groups = (rec['groups'] as List<dynamic>).cast<Map<String, dynamic>>();
    return [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 4),
        child: Text(rec['name'] as String, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
      ),
      if (combined.isNotEmpty)
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 6, 16, 0),
          child: Text('All clips of a group in one video'),
        ),
      for (final v in combined) _tile(v),
      for (final g in groups)
        ExpansionTile(
          title: Text('${g['name']} · ${(g['clips'] as List<dynamic>).length} separate clips'),
          children: [
            for (final c in (g['clips'] as List<dynamic>).cast<Map<String, dynamic>>()) _tile(c, prefix: '${g['name']}'),
          ],
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clip finder results'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => setState(() => _future = _load()),
          ),
        ],
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text('Could not load the list.\n${snap.error}\n\nCheck that Tailscale is connected, then tap refresh.', textAlign: TextAlign.center),
              ),
            );
          }
          final recs = snap.data ?? const <Map<String, dynamic>>[];
          if (recs.isEmpty) {
            return const Center(child: Text('No clips yet.'));
          }
          return ListView(children: [for (final r in recs) ..._recording(r)]);
        },
      ),
    );
  }
}
