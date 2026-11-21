import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;

import '../../shared/utils/conversation_context_menu.dart' show ConduitContextMenuAction;
import 'vice_menus.dart';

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
      );

  final int id;
  final String source;
  final String kind;
  final String url;
  final String author;
  final String title;
  final String collection;
  final String thumb;
}

/// Native search over everything saved from X, LPSG and TikTok (served by the Vice search server).
class SavedSearchPage extends StatefulWidget {
  const SavedSearchPage({super.key});

  @override
  State<SavedSearchPage> createState() => _SavedSearchPageState();
}

class _SavedSearchPageState extends State<SavedSearchPage> {
  final TextEditingController _q = TextEditingController();
  final ScrollController _scroll = ScrollController();
  final List<SavedItem> _items = [];
  Map<String, int> _sources = {};
  String? _source; // null = all
  bool _mediaOnly = false;
  // Start on the TikTok collection with the muscle emoji; the chip turns it off.
  static const String _muscleTag = 'c:💪🏽';
  bool _muscleOnly = true;
  String _sort = 'relevance';
  String? _kind;
  String _author = '';
  DateTime? _dfrom;
  DateTime? _dto;
  final Set<String> _tags = {};
  Map<String, int> _kinds = {};
  Map<String, int> _tagFacets = {};
  int _seed = 1;
  int _total = 0;
  bool _loading = false;
  bool _done = false;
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
    _reload();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _q.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<dynamic> _get(String path, Map<String, String> params) async {
    final uri = Uri.parse('$kSavedSearchBase$path').replace(queryParameters: params.isEmpty ? null : params);
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 12);
    try {
      final req = await client.getUrl(uri);
      final res = await req.close().timeout(const Duration(seconds: 25));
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
      final s = (d['sources'] as Map<String, dynamic>? ?? {}).map((k, v) => MapEntry(k, (v as num).toInt()));
      final k = (d['kinds'] as Map<String, dynamic>? ?? {}).map((k, v) => MapEntry(k, (v as num).toInt()));
      final t = (d['tags'] as Map<String, dynamic>? ?? {}).map((k, v) => MapEntry(k, (v as num).toInt()));
      if (mounted) {
        setState(() {
          _sources = s;
          _kinds = k;
          _tagFacets = t;
        });
      }
    } catch (_) {}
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
      final params = <String, String>{
        if (_q.text.trim().isNotEmpty) 'q': _q.text.trim(),
        if (_muscleOnly) 's': 'tiktok' else if (_source != null) 's': _source!,
        if (_mediaOnly) 'm': '1',
        if (_muscleOnly || _tags.isNotEmpty) 't': [if (_muscleOnly) _muscleTag, ..._tags].join(','),
        if (_kind != null) 'kind': _kind!,
        if (_author.trim().isNotEmpty) 'a': _author.trim(),
        if (_sort != 'relevance') 'sort': _sort,
        if (_sort == 'random') 'seed': '$_seed',
        if (_dfrom != null) 'df': _ymd(_dfrom!),
        if (_dto != null) 'dt': _ymd(_dto!),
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
      if (gen == _gen && mounted) setState(() => _error = 'Could not reach the search server. Is Tailscale on?');
    } finally {
      if (gen == _gen && mounted) setState(() => _loading = false);
    }
  }

  void _onChanged(String _) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 450), _reload);
  }

  Future<void> _open(SavedItem it) async {
    final u = Uri.tryParse(it.url);
    if (u != null) await launchUrl(u, mode: LaunchMode.externalApplication);
  }

  static String _ymd(DateTime d) => '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  static const Map<String, String> _sortNames = {
    'relevance': 'Best match',
    'saved_new': 'Saved: newest',
    'saved_old': 'Saved: oldest',
    'posted_new': 'Posted: newest',
    'posted_old': 'Posted: oldest',
    'likes': 'Most likes',
    'reposts': 'Most reposts',
    'views': 'Most views',
    'random': 'Random',
    'author': 'Author A-Z',
  };

  int get _activeFilters =>
      (_sort != 'relevance' ? 1 : 0) +
      (_kind != null ? 1 : 0) +
      (_author.trim().isNotEmpty ? 1 : 0) +
      (_dfrom != null ? 1 : 0) +
      (_dto != null ? 1 : 0) +
      _tags.length;

  String _tagLabel(String k) {
    final i = k.indexOf('/');
    final src = i > 0 ? k.substring(0, i) : '';
    var t = i > 0 ? k.substring(i + 1) : k;
    if (t.startsWith('c:')) t = t.substring(2);
    return '${_label(src)}: $t';
  }

  Future<void> _openFilters() async {
    final authorCtl = TextEditingController(text: _author);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          void apply(VoidCallback f) {
            setSheet(f);
            setState(f);
          }

          final src = _muscleOnly ? 'tiktok' : _source;
          final kinds = _kinds.entries.where((e) => src == null || e.key.startsWith('$src/')).toList();
          final tagList = _tagFacets.entries.where((e) => src == null || e.key.startsWith('$src/')).toList()
            ..sort((a, b) => b.value.compareTo(a.value));
          Widget chip(String label, bool on, VoidCallback t) => Padding(
                padding: const EdgeInsets.only(right: 8, bottom: 8),
                child: ChoiceChip(label: Text(label), selected: on, onSelected: (_) => t()),
              );
          Future<void> pick(bool from) async {
            final now = DateTime.now();
            final d = await showDatePicker(
              context: ctx,
              initialDate: (from ? _dfrom : _dto) ?? now,
              firstDate: DateTime(2015),
              lastDate: now,
            );
            if (d != null) apply(() => from ? _dfrom = d : _dto = d);
          }

          return Padding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, MediaQuery.of(ctx).viewInsets.bottom + 16),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Sort by', style: TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Wrap(children: [
                    for (final e in _sortNames.entries)
                      chip(e.value, _sort == e.key, () => apply(() {
                            _sort = e.key;
                            if (e.key == 'random') _seed++;
                          })),
                  ]),
                  if (kinds.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    const Text('Type', style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    Wrap(children: [
                      for (final e in kinds)
                        chip('${e.key.substring(e.key.indexOf('/') + 1).isEmpty ? 'other' : e.key.substring(e.key.indexOf('/') + 1)} ${e.value}', _kind == e.key.substring(e.key.indexOf('/') + 1),
                            () => apply(() {
                                  final k = e.key.substring(e.key.indexOf('/') + 1);
                                  _kind = _kind == k ? null : k;
                                })),
                    ]),
                  ],
                  const SizedBox(height: 8),
                  const Text('Creator', style: TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: authorCtl,
                    onChanged: (v) => _author = v,
                    onSubmitted: (_) => setState(() => _author = authorCtl.text),
                    decoration: InputDecoration(hintText: 'e.g. @bradleymartyn', isDense: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                  ),
                  const SizedBox(height: 14),
                  const Text('Saved between', style: TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Row(children: [
                    OutlinedButton(onPressed: () => pick(true), child: Text(_dfrom == null ? 'From' : _ymd(_dfrom!))),
                    const SizedBox(width: 8),
                    OutlinedButton(onPressed: () => pick(false), child: Text(_dto == null ? 'To' : _ymd(_dto!))),
                    if (_dfrom != null || _dto != null)
                      TextButton(onPressed: () => apply(() {
                            _dfrom = null;
                            _dto = null;
                          }), child: const Text('Clear')),
                  ]),
                  if (tagList.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    const Text('Tags and collections', style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    Wrap(children: [
                      for (final e in tagList.take(40))
                        chip('${_tagLabel(e.key)} ${e.value}', _tags.contains(e.key.substring(e.key.indexOf('/') + 1)),
                            () => apply(() {
                                  final t = e.key.substring(e.key.indexOf('/') + 1);
                                  _tags.contains(t) ? _tags.remove(t) : _tags.add(t);
                                })),
                    ]),
                  ],
                  const SizedBox(height: 12),
                  Row(children: [
                    TextButton(
                      onPressed: () {
                        authorCtl.clear();
                        apply(() {
                          _sort = 'relevance';
                          _kind = null;
                          _author = '';
                          _dfrom = null;
                          _dto = null;
                          _tags.clear();
                        });
                      },
                      child: const Text('Reset'),
                    ),
                    const Spacer(),
                    FilledButton(
                      onPressed: () {
                        setState(() => _author = authorCtl.text);
                        Navigator.of(ctx).pop();
                      },
                      child: const Text('Show results'),
                    ),
                  ]),
                ],
              ),
            ),
          );
        },
      ),
    );
    authorCtl.dispose();
    _reload();
  }

  String _label(String s) => switch (s) { 'twitter' => 'X', 'tiktok' => 'TikTok', 'lpsg' => 'LPSG', _ => s };

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Saved search')),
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
                hintText: 'Search words, topics or creators',
                prefixIcon: const Icon(Icons.search),
                isDense: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ),
          SizedBox(
            height: 42,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              children: [
                _chip('Filters${_activeFilters > 0 ? ' ($_activeFilters)' : ''}', _activeFilters > 0, _openFilters),
                _chip('💪🏽 only', _muscleOnly, () {
                  _muscleOnly = !_muscleOnly;
                  _reload();
                }),
                if (!_muscleOnly) ...[
                  _chip('All', _source == null, () {
                    _source = null;
                    _reload();
                  }),
                  for (final e in _sources.entries)
                    _chip('${_label(e.key)} ${e.value}', _source == e.key, () {
                      _source = e.key;
                      _reload();
                    }),
                ],
                _chip('Media only', _mediaOnly, () {
                  _mediaOnly = !_mediaOnly;
                  _reload();
                }),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                _error ?? (_loading && _items.isEmpty ? 'Searching…' : '$_total results'),
                style: TextStyle(color: _error != null ? cs.error : cs.onSurfaceVariant, fontSize: 12.5),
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

  Widget _chip(String label, bool on, VoidCallback onTap) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: on ? cs.primary : cs.surface.withValues(alpha: 0.0),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: on ? cs.primary : cs.outline.withValues(alpha: 0.4)),
          ),
          child: Text(label, style: TextStyle(color: on ? cs.onPrimary : cs.onSurface, fontSize: 13.5)),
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
                  Positioned(
                    left: 6,
                    top: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.6), borderRadius: BorderRadius.circular(8)),
                      child: Text(_label(it.source), style: const TextStyle(color: Colors.white, fontSize: 11)),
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
