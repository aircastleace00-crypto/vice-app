import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';

import 'vice_video_player.dart';

const _libraryUrl = 'https://vice.tailc49f8c.ts.net:8448/vice-media/clipfind-out/library.json';
const _driveBase = 'https://vice.tailc49f8c.ts.net:8448/';

/// Your Google Drive videos (the same list as the website on port 8097), played in Vice's own player.
class ViceDriveLibraryPage extends StatefulWidget {
  const ViceDriveLibraryPage({super.key});

  @override
  State<ViceDriveLibraryPage> createState() => _ViceDriveLibraryPageState();
}

class _Vid {
  _Vid(this.path, this.size);
  final String path;
  final int size;
  String get name => path.split('/').last;
  String get folder => path.contains('/') ? path.substring(0, path.lastIndexOf('/')) : '';
  String get url => _driveBase + path.split('/').map(Uri.encodeComponent).join('/');
}

class _ViceDriveLibraryPageState extends State<ViceDriveLibraryPage> {
  late Future<List<_Vid>> _future = _load();
  String _q = '';

  Future<List<_Vid>> _load() async {
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 15);
    try {
      final req = await client.getUrl(Uri.parse('$_libraryUrl?t=${DateTime.now().millisecondsSinceEpoch}'));
      final res = await req.close().timeout(const Duration(seconds: 30));
      if (res.statusCode != 200) throw 'The server answered ${res.statusCode}';
      final data = jsonDecode(await res.transform(utf8.decoder).join()) as Map<String, dynamic>;
      return [for (final v in (data['videos'] as List<dynamic>)) _Vid((v as Map)['p'] as String, (v['s'] as num).toInt())];
    } finally {
      client.close();
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Drive videos')),
      body: FutureBuilder<List<_Vid>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) return const Center(child: CircularProgressIndicator());
          if (snap.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text('Could not load the list: ${snap.error}', textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  FilledButton(onPressed: () => setState(() => _future = _load()), child: const Text('Try again')),
                ]),
              ),
            );
          }
          final all = snap.data!;
          final words = _q.toLowerCase().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
          final shown = words.isEmpty ? all : all.where((v) => words.every((w) => v.path.toLowerCase().contains(w))).toList();
          return Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search ${all.length} videos',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                  isDense: true,
                ),
                onChanged: (t) => setState(() => _q = t),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: shown.length,
                itemBuilder: (context, i) {
                  final v = shown[i];
                  return ListTile(
                    leading: Icon(Icons.play_circle_outline, color: cs.primary),
                    title: Text(v.name, maxLines: 2, overflow: TextOverflow.ellipsis),
                    subtitle: Text('${v.folder.isEmpty ? 'Drive' : v.folder}  ·  ${(v.size / 1048576).toStringAsFixed(0)} MB'),
                    onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
                      builder: (_) => ViceVideoPlayerPage(url: v.url, title: v.name, id: v.path),
                    )),
                  );
                },
              ),
            ),
          ]);
        },
      ),
    );
  }
}
