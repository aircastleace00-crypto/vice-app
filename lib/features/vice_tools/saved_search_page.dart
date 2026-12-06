import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;

import '../../shared/utils/conversation_context_menu.dart' show ConduitContextMenuAction;
import '../../shared/widgets/themed_sheets.dart';
import 'vice_menus.dart';
import 'vice_finder_float.dart';

const String kSavedSearchBase = 'https://vice.tailc49f8c.ts.net:8443';

class SavedItem {
  SavedItem({
    required this.id,
    required this.source,
    required this.kind,
    required this.url,
    required this.author,
    required this.title,
    required this.collection,
    required this.thumb,
    this.live = false,
    this.duration,
  });

  factory SavedItem.fromJson(Map<String, dynamic> j) => SavedItem(
        id: (j['id'] as num?)?.toInt() ?? 0,
        source: (j['source'] ?? '').toString(),
        kind: (j['kind'] ?? '').toString(),
        url: (j['url'] ?? '').toString(),
        author: (j['author'] ?? '').toString(),
        title: (j['title'] ?? '').toString(),
        collection: (j['collection'] ?? '').toString(),
        thumb: (j['thumb'] ?? '').toString(),
        live: j['live'] == true,
        duration: (j['duration'] as num?)?.toInt(),
      );

  final int id;
  final String source;
  final String kind;
  final String url;
  final String author;
  final String title;
  final String collection;
  final String thumb;
  final bool live;
  final int? duration;
}

/// A specific thing to search within one platform (e.g. X "Likes", TikTok collection "Perfection").
class _Specific {
  _Specific(this.tag, this.label, this.count);
  final String tag; // e.g. "likes" or "c:Perfection"
  final String label;
  final int count;
}

const Map<String, String> _platformLabel = {'twitter': 'X', 'tiktok': 'TikTok', 'lpsg': 'LPSG', 'web': 'Web', 'thisvid': 'ThisVid', 'youtube': 'YouTube', 'xvideos': 'XVideos', 'pornhub': 'Pornhub', 'reddit': 'Reddit', 'saved': 'My saves'};
// preferred display order; anything else found in the facets is appended after, alphabetically
const List<String> _platformOrder = ['lpsg', 'twitter', 'tiktok', 'thisvid'];
// sites the Everywhere search asks, in display order
const List<String> _hubSources = ['saved', 'youtube', 'thisvid', 'xvideos', 'pornhub', 'twitter', 'tiktok', 'lpsg', 'reddit'];
const Map<String, String> _hubKey = {'twitter': 'x'};
const List<List<String>> _sorts = [['newest', 'Newest'], ['oldest', 'Oldest'], ['random', 'Random'], ['popular', 'Popular']];

String _platformName(String s) => _platformLabel[s] ?? s;

/// Native search over everything saved from X, LPSG and TikTok (served by the Vice search server).
/// Flow: type words -> pick which platforms to search -> pick what specifically within each picked platform.
class SavedSearchPage extends StatefulWidget {
  const SavedSearchPage({super.key, this.embedded = false});
  final bool embedded;

  @override
  State<SavedSearchPage> createState() => _SavedSearchPageState();
}

class _SavedSearchPageState extends State<SavedSearchPage> {
  final TextEditingController _q = TextEditingController();
  final ScrollController _scroll = ScrollController();
  final List<SavedItem> _items = [];

  List<String> _platforms = []; // every platform that exists, in display order
  final Set<String> _platformsOn = {}; // selected platforms; empty once loaded = "all" (never left empty after facets load)
  Map<String, List<_Specific>> _specificsOf = {}; // platform -> its specific options
  final Map<String, Set<String>> _specificsOn = {}; // platform -> selected specific tags (empty = everything in that platform)
  String? _expanded; // which platform's specifics row is showing
  bool _everywhere = false; // false = search only what he saved; true = search every site
  String _sort = 'newest';
  int _seed = DateTime.now().millisecondsSinceEpoch % 100000;
  final Set<String> _hubOn = {..._hubSources};

  int _total = 0;
  bool _loading = false;
  bool _done = false;
  bool _facetsFailed = false;
  bool _facetsRetried = false;
  String? _error;
  Timer? _debounce;
  int _gen = 0;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      if (_scroll.position.pixels > _scroll.position.maxScrollExtent - 600) _load();
    });
    _facets();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _q.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<dynamic> _get(String path, Map<String, String> params, {Duration timeout = const Duration(seconds: 25)}) async {
    final uri = Uri.parse('$kSavedSearchBase$path').replace(queryParameters: params.isEmpty ? null : params);
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 12);
    try {
      final req = await client.getUrl(uri);
      final res = await req.close().timeout(timeout);
      final body = await res.transform(utf8.decoder).join();
      if (res.statusCode != 200) throw HttpException('HTTP ${res.statusCode}');
      return jsonDecode(body);
    } finally {
      client.close(force: true);
    }
  }

  Future<void> _facets() async {
    try {
      final d = await _get('/api/facets', {}) as Map<String, dynamic>;
      final sources = (d['sources'] as Map<String, dynamic>? ?? {}).map((k, v) => MapEntry(k, (v as num).toInt()));
      final tags = (d['tags'] as Map<String, dynamic>? ?? {}).map((k, v) => MapEntry(k, (v as num).toInt()));
      final order = [
        for (final p in _platformOrder) if (sources.containsKey(p)) p,
        for (final p in sources.keys.where((p) => !_platformOrder.contains(p))) p,
      ];
      final specifics = <String, List<_Specific>>{};
      for (final e in tags.entries) {
        final i = e.key.indexOf('/');
        if (i < 0) continue;
        final src = e.key.substring(0, i);
        final tag = e.key.substring(i + 1);
        if (tag == 'collection') continue; // redundant with the named collections below
        final label = tag.startsWith('c:') ? tag.substring(2) : (tag[0].toUpperCase() + tag.substring(1));
        (specifics[src] ??= []).add(_Specific(tag, label, e.value));
      }
      for (final list in specifics.values) {
        list.sort((a, b) => b.count.compareTo(a.count));
      }
      if (!mounted) return;
      setState(() {
        _platforms = order;
        _specificsOf = specifics;
        _platformsOn.addAll(order); // start with every platform selected
      });
      _reload();
    } catch (_) {
      if (!mounted) return;
      if (!_facetsRetried) {
        _facetsRetried = true;
        await Future<void>.delayed(const Duration(seconds: 2));
        if (mounted) _facets();
        return;
      }
      setState(() => _facetsFailed = true);
    }
  }

  void _reload() {
    _gen++;
    setState(() {
      _items.clear();
      _done = false;
      _error = null;
    });
    _load();
  }

  Future<void> _load() async {
    if (_loading || _done) return;
    final gen = _gen;
    setState(() => _loading = true);
    try {
      if (_everywhere) {
        if (_q.text.trim().isEmpty) {
          setState(() { _total = 0; _done = true; });
          return;
        }
        final src = [for (final p in _hubSources) if (_hubOn.contains(p)) _hubKey[p] ?? p].join(',');
        // The hub asks several outside sites in parallel and waits up to ~35s for slow ones before giving up on just those;
        // this must stay comfortably longer than that so a slow site doesn't look like "search is broken".
        final d = await _get('/api/hub', {'q': _q.text.trim(), 'src': src.isEmpty ? 'saved' : src}, timeout: const Duration(seconds: 45)) as Map<String, dynamic>;
        if (gen != _gen || !mounted) return;
        final got = [for (final r in (d['items'] as List? ?? const [])) SavedItem.fromJson(r as Map<String, dynamic>)];
        setState(() {
          _items.addAll(got);
          _total = got.length;
          _done = true;
        });
        return;
      }
      final specifics = <String>[
        for (final p in _specificsOn.keys) for (final t in _specificsOn[p]!) '$p:$t',
      ];
      final params = <String, String>{
        if (_q.text.trim().isNotEmpty) 'q': _q.text.trim(),
        if (_platformsOn.length < _platforms.length) 's': _platformsOn.join(','),
        if (specifics.isNotEmpty) 'sp': specifics.join(','),
        'sort': _sort,
        'seed': '$_seed',
        'off': '${_items.length}',
        'n': '40',
      };
      final d = await _get('/api/search', params) as Map<String, dynamic>;
      if (gen != _gen || !mounted) return;
      final got = [for (final r in (d['items'] as List? ?? const [])) SavedItem.fromJson(r as Map<String, dynamic>)];
      setState(() {
        _items.addAll(got);
        _total = (d['total'] as num?)?.toInt() ?? _items.length;
        if (got.isEmpty || _items.length >= _total) _done = true;
      });
    } catch (e) {
      if (gen == _gen && mounted) setState(() => _error = 'Could not reach the search server. Tap to try again.');
    } finally {
      if (gen == _gen && mounted) setState(() => _loading = false);
    }
  }

  void _onChanged(String _) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 450), _reload);
  }

  void _togglePlatform(String p) {
    if (_platformsOn.contains(p) && _platformsOn.length == 1) return; // keep at least one platform on
    setState(() {
      if (_platformsOn.contains(p)) {
        _platformsOn.remove(p);
        if (_expanded == p) _expanded = null;
      } else {
        _platformsOn.add(p);
        // Show what's specifically searchable in this platform right away, no long-press needed.
        if (_specificsOf[p]?.isNotEmpty ?? false) _expanded = p;
      }
    });
    _reload();
  }

  void _toggleSpecific(String platform, String tag) {
    setState(() {
      final s = _specificsOn.putIfAbsent(platform, () => {});
      if (s.contains(tag)) {
        s.remove(tag);
      } else {
        s.add(tag);
      }
    });
    _reload();
  }

  bool get _filtersActive => _everywhere
      ? _hubOn.length < _hubSources.length
      : _sort != 'newest' || _platformsOn.length < _platforms.length || _specificsOn.values.any((s) => s.isNotEmpty);

  void _openFilters() {
    ThemedSheets.showSurface<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return StatefulBuilder(builder: (sheetContext, setSheetState) {
          final cs = Theme.of(sheetContext).colorScheme;
          void refresh(VoidCallback mutate) {
            mutate();
            setSheetState(() {});
          }
          return Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_everywhere ? 'Which sites' : 'Sort & platforms',
                    style: TextStyle(color: cs.onSurface, fontSize: 16, fontWeight: FontWeight.w700)),
                const SizedBox(height: 12),
                if (!_everywhere) ...[
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final s in _sorts)
                        _chip(s[1], _sort == s[0], () => refresh(() {
                              _sort = s[0];
                              if (s[0] == 'random') _seed = DateTime.now().millisecondsSinceEpoch % 100000;
                              _reload();
                            })),
                    ],
                  ),
                  if (_platforms.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final p in _platforms)
                          _chip(_platformName(p), _platformsOn.contains(p), () => refresh(() => _togglePlatform(p)),
                              onLongPress: (_specificsOf[p]?.isNotEmpty ?? false)
                                  ? () => refresh(() => _expanded = _expanded == p ? null : p)
                                  : null,
                              trailing: (_platformsOn.contains(p) && (_specificsOf[p]?.isNotEmpty ?? false))
                                  ? Icon(_expanded == p ? Icons.expand_less : Icons.expand_more,
                                      size: 16, color: _platformsOn.contains(p) ? cs.onPrimary : cs.onSurface)
                                  : null),
                      ],
                    ),
                  ],
                  if (_expanded != null && (_specificsOf[_expanded]?.isNotEmpty ?? false)) ...[
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final s in _specificsOf[_expanded]!)
                          _chip('${s.label} ${s.count}', _specificsOn[_expanded]?.contains(s.tag) ?? false,
                              () => refresh(() => _toggleSpecific(_expanded!, s.tag))),
                      ],
                    ),
                  ],
                ] else
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final p in _hubSources)
                        _chip(_platformName(p), _hubOn.contains(p), () => refresh(() {
                              if (!_hubOn.remove(p)) _hubOn.add(p);
                              _reload();
                            })),
                    ],
                  ),
              ],
            ),
          );
        });
      },
    );
  }

  Future<void> _open(SavedItem it) async {
    final u = Uri.tryParse(it.url);
    if (u == null || !mounted) return;
    final msg = ScaffoldMessenger.of(context);
    // Resolve can legitimately take close to a minute (slow source site); the snackbar must outlive that
    // wait or it vanishes while we're still working and the tap looks like it did nothing.
    msg.showSnackBar(const SnackBar(content: Text('Opening in Vice...'), duration: Duration(seconds: 95)));
    bool resolved = false;
    try {
      final client = HttpClient()..connectionTimeout = const Duration(seconds: 10);
      try {
        final r = await client.postUrl(Uri.parse('https://vice.tailc49f8c.ts.net:8449/api/webplay/resolve'));
        r.headers.contentType = ContentType.json;
        r.add(utf8.encode(jsonEncode({'page': it.url, 'media': '', 'referer': it.url, 'title': it.title})));
        final resp = await r.close().timeout(const Duration(seconds: 90));
        final txt = await resp.transform(utf8.decoder).join();
        if (resp.statusCode < 300) {
          final j = Map<String, dynamic>.from(jsonDecode(txt) as Map);
          resolved = true;
          if (mounted) {
            msg.hideCurrentSnackBar();
            ViceFinderFloat.openNativeUrlSlot(context, 'saved', '${j['url']}', '${j['title'] ?? it.title}');
          }
        }
      } finally {
        client.close(force: true);
      }
    } catch (_) {
      // fall through to the "open the page instead" fallback below
    }
    if (resolved) return;
    if (!mounted) return;
    msg.hideCurrentSnackBar();
    msg.showSnackBar(const SnackBar(content: Text('No video found there, opening the page instead.'), duration: Duration(seconds: 3)));
    await launchUrl(u, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: widget.embedded ? const Color(0xFF141418) : null,
      appBar: widget.embedded ? null : AppBar(title: const Text('Saved search')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 6, 14, 6),
            child: TextField(
              controller: _q,
              onChanged: _onChanged,
              onSubmitted: (_) => _reload(),
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: _everywhere ? 'Search every site' : 'Search what you saved',
                prefixIcon: const Icon(Icons.search),
                isDense: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ),
          SizedBox(
            height: 42,
            child: Row(
              children: [
                Expanded(
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    children: [
                      _chip('My saves', !_everywhere, () { if (_everywhere) { setState(() => _everywhere = false); _reload(); } }),
                      _chip('Everywhere', _everywhere, () { if (!_everywhere) { setState(() => _everywhere = true); _reload(); } }),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: GestureDetector(
                    onTap: _openFilters,
                    child: Container(
                      width: 42,
                      height: 42,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: _filtersActive ? cs.primary : cs.surface.withValues(alpha: 0.0),
                        shape: BoxShape.circle,
                        border: Border.all(color: _filtersActive ? cs.primary : cs.outline.withValues(alpha: 0.4)),
                      ),
                      child: Icon(Icons.tune, size: 19, color: _filtersActive ? cs.onPrimary : cs.onSurface),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: GestureDetector(
                onTap: _facetsFailed ? (() { setState(() { _facetsFailed = false; _facetsRetried = false; }); _facets(); }) : (_error != null ? _reload : null),
                child: Text(
                  _facetsFailed
                      ? 'Could not reach the search server. Tap to try again.'
                      : (_error ?? (_loading && _items.isEmpty ? 'Searching…' : (_everywhere && _q.text.trim().isEmpty ? 'Type something to search every site' : '$_total results'))),
                  style: TextStyle(color: (_error != null || _facetsFailed) ? cs.error : cs.onSurfaceVariant, fontSize: 12.5),
                ),
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              controller: _scroll,
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 24),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.68,
              ),
              itemCount: _items.length + (_loading ? 1 : 0),
              itemBuilder: (context, i) {
                if (i >= _items.length) return const Center(child: CircularProgressIndicator());
                return _card(_items[i], cs);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, bool on, VoidCallback onTap, {VoidCallback? onLongPress, Widget? trailing}) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: onTap,
        onLongPress: onLongPress,
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: on ? cs.primary : cs.surface.withValues(alpha: 0.0),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: on ? cs.primary : cs.outline.withValues(alpha: 0.4)),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Text(label, style: TextStyle(color: on ? cs.onPrimary : cs.onSurface, fontSize: 13.5)),
            if (trailing != null) ...[const SizedBox(width: 4), trailing],
          ]),
        ),
      ),
    );
  }

  Widget _card(SavedItem it, ColorScheme cs) {
    final thumb = it.thumb.isEmpty ? null : '$kSavedSearchBase${it.thumb}';
    return viceLinkMenu(
      onOpen: () => _open(it),
      url: it.url,
      copyText: it.title,
      shareText: it.url,
      extra: [
        if (it.author.isNotEmpty)
          ConduitContextMenuAction(
            cupertinoIcon: CupertinoIcons.person_crop_circle,
            materialIcon: Icons.person_search,
            label: 'More from ${it.author}',
            onSelected: () async {
              _q.text = it.author;
              _reload();
            },
          ),
      ],
      child: GestureDetector(
      onTap: () => _open(it),
      child: Container(
        decoration: BoxDecoration(
          color: cs.surfaceContainerHighest.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.4)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  thumb == null
                      ? Container(color: cs.surfaceContainerHighest, child: const Icon(Icons.bookmark_outline))
                      : Image.network(
                          thumb,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(color: cs.surfaceContainerHighest, child: const Icon(Icons.image_not_supported_outlined)),
                        ),
                  if (it.duration != null && it.duration! > 0)
                    Positioned(
                      right: 6,
                      bottom: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.65), borderRadius: BorderRadius.circular(6)),
                        child: Text('${it.duration! ~/ 60}:${(it.duration! % 60).toString().padLeft(2, '0')}', style: const TextStyle(color: Colors.white, fontSize: 11)),
                      ),
                    ),
                  Positioned(
                    left: 6,
                    top: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.6), borderRadius: BorderRadius.circular(8)),
                      child: Text(_platformName(it.source), style: const TextStyle(color: Colors.white, fontSize: 11)),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(9, 7, 9, 9),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    it.title.isEmpty ? it.url : it.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13, height: 1.25),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    it.author,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ));
  }
}
