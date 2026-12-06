import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

import 'vice_card_preview.dart';
import 'vice_creator_page.dart';
import 'vice_finder_float.dart';
import 'vice_native_player.dart';

/// StreamRecorder inside Vice: your recordings as cards. Tap one and it plays at once in the Vice player
/// (zoom, skip, scrub, translation, pins), while the server reads it in the background; the search layer
/// (tags, pins, heat on the timeline) fades in as each part is read. Nothing is downloaded.
class ViceSrPage extends StatefulWidget {
  const ViceSrPage({super.key, this.embedded = false, this.initialWho, this.query = '', this.initialView = 'recent', this.hideViews = false});
  final String initialView;   // 'recent', 'favorites', 'later' or 'expiring'
  final bool hideViews;       // the merged Videos screen has its own chip row, so this page does not draw one
  final bool embedded;
  final String query;   // embedded: the search text typed in the Videos page (so there is only one search bar)
  final String? initialWho;   // open straight on one streamer's recordings (back arrow then leaves the page)

  @override
  State<ViceSrPage> createState() => _ViceSrPageState();
}

class _Item {
  _Item(Map<String, dynamic> j)
      : id = '${j['id']}',
        streamer = '${j['streamer'] ?? ''}',
        platform = '${j['platform'] ?? ''}',
        title = '${j['title'] ?? ''}',
        at = '${j['at'] ?? ''}',
        duration = ((j['duration'] ?? 0) as num).toDouble(),
        thumb = '${j['thumb'] ?? ''}',
        daysLeft = (j['days_left'] as num?)?.toDouble(),
        later = j['later'] == true,
        vid = j['vid'] as String?,
        searchable = j['searchable'] == true,
        indexedTo = ((j['indexed_to'] ?? 0) as num).toDouble(),
        resume = ((j['resume'] ?? 0) as num).toDouble(),
        tags = {
          for (final e in ((j['tags'] as Map?) ?? {}).entries) '${e.key}': (((e.value as Map)['s'] ?? 0) as num).toInt() + (((e.value as Map)['w'] ?? 0) as num).toInt()
        };
  final Map<String, int> tags; // tag -> number of moments found
  final String id, streamer, platform, title, at, thumb;
  final double duration;
  final double? daysLeft;
  final bool later, searchable;
  final String? vid;
  final double indexedTo, resume;
}

class _ViceSrPageState extends State<ViceSrPage> {
  // tells the server what happened on the phone (shows up in /tmp/scrub-client.log as app:sr ...)
  void _log(String m) {
    try {
      http
          .post(Uri.parse('$kViceFinderBase/api/clientlog'), headers: {'Content-Type': 'text/plain'}, body: jsonEncode({'m': 'app:sr $m', 'ua': 'app', 'page': 'sr'}))
          .timeout(const Duration(seconds: 5))
          .catchError((_) => http.Response('', 0));
    } catch (_) {}
  }

  bool _peopleFailed = false;
  final Set<String> _favs = {};

  Future<void> _loadFavs() async {
    try {
      final r = jsonDecode((await http.get(Uri.parse('$kViceFinderBase/api/sr/favorites')).timeout(const Duration(seconds: 20))).body) as Map<String, dynamic>;
      if (!mounted) return;
      setState(() => _favs..clear()..addAll(((r['starred'] as List?) ?? []).map((e) => '$e'.toLowerCase())));
    } catch (_) {}
  }

  Future<void> _toggleFav(String name) async {
    HapticFeedback.selectionClick();
    final k = name.toLowerCase();
    final on = !_favs.contains(k);
    setState(() => on ? _favs.add(k) : _favs.remove(k));
    try {
      await http.post(Uri.parse('$kViceFinderBase/api/sr/favorites'), headers: {'Content-Type': 'application/json'}, body: jsonEncode({'name': name, 'on': on})).timeout(const Duration(seconds: 15));
    } catch (_) {
      if (mounted) setState(() => on ? _favs.remove(k) : _favs.add(k));
    }
  }

  static const bg = Color(0xFF141418);
  static const accent = Color(0xFF5A28C0);
  static const views = <(String, String)>[('favorites', 'Favorites'), ('later', 'Watch later'), ('expiring', 'Expiring')];
  static const tagList = <(String, String)>[('shirtless', 'Shirtless'), ('abs', 'Abs'), ('muscles', 'Muscles'), ('flex', 'Flex'), ('bulge', 'Bulge')];

  late String _view = widget.initialView;
  String _who = '';
  String _q = '';
  final Set<String> _tags = {};
  bool _searching = false, _tagScan = false;
  final List<_Item> _items = [];
  List<Map<String, dynamic>> _streamers = [];
  int _total = 0;
  bool _loading = true, _more = false, _refreshing = false;
  String? _err;
  String? _opening;
  Timer? _poll, _debounce;
  final _scroll = ScrollController();
  final _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.initialWho != null) _who = widget.initialWho!;
    if (widget.query.isNotEmpty) _q = widget.query;
    _load();
    _loadFavs();
    if (widget.embedded) _loadPeople();
    _scroll.addListener(() {
      if (_scroll.position.pixels > _scroll.position.maxScrollExtent - 600) _loadMore();
    });
    _poll = Timer.periodic(const Duration(seconds: 10), (_) => _quiet());
  }

  @override
  void didUpdateWidget(ViceSrPage old) {
    super.didUpdateWidget(old);
    if (widget.embedded && widget.query != old.query) {
      _debounce?.cancel();
      _debounce = Timer(const Duration(milliseconds: 400), () {
        if (!mounted) return;
        _q = widget.query;
        _items.clear();
        _load();
      });
    }
  }

  @override
  void dispose() {
    _poll?.cancel();
    _debounce?.cancel();
    _scroll.dispose();
    _search.dispose();
    super.dispose();
  }

  Uri _uri({int offset = 0}) {
    final v = _who.isNotEmpty ? 'streamer' : _view;
    return Uri.parse('$kViceFinderBase/api/sr/list').replace(queryParameters: {
      'view': v,
      'who': _who,
      'q': _q,
      'tags': _tags.join(','),
      if (_who.isNotEmpty && _view == 'later') 'later': '1',
      'offset': '$offset',
      'limit': '60',
    });
  }

  // last answer per list, kept for the whole app run: a tab shows its old list at once while the new one loads (no blank grid)
  static final Map<String, Map<String, dynamic>> _cache = {};

  Future<void> _load() async {
    final key = _uri().toString();
    final hit = _cache[key];
    if (hit != null && _items.isEmpty) {
      _items.addAll((hit['items'] as List).map((e) => _Item(e as Map<String, dynamic>)));
      _total = (hit['total'] as num).toInt();
    }
    setState(() {
      _loading = _items.isEmpty;
      _err = null;
    });
    try {
      final r = jsonDecode((await http.get(_uri()).timeout(const Duration(seconds: 40))).body) as Map<String, dynamic>;
      _cache[key] = r;
      _items
        ..clear()
        ..addAll((r['items'] as List).map((e) => _Item(e as Map<String, dynamic>)));
      _total = (r['total'] as num).toInt();
      _refreshing = r['refreshing'] == true;
      _tagScan = r['tag_scan'] == true;
      _log('loaded view=$_view who=$_who q=$_q tags=${_tags.join(',')} total=$_total');
    } catch (e) {
      if (_items.isEmpty) _err = 'Could not load your recordings. Pull down to try again.';
      _log('load FAILED $e');
    }
    if (mounted) setState(() => _loading = false);
  }

  // keeps the "Reading 40%" / "Searchable" marks fresh without flicker
  Future<void> _quiet() async {
    if (!mounted || _loading || _opening != null || _searching) return;
    try {
      final r = jsonDecode((await http.get(_uri()).timeout(const Duration(seconds: 20))).body) as Map<String, dynamic>;
      final fresh = (r['items'] as List).map((e) => _Item(e as Map<String, dynamic>)).toList();
      if (!mounted) return;
      setState(() {
        for (var i = 0; i < fresh.length && i < _items.length; i++) {
          if (_items[i].id == fresh[i].id) _items[i] = fresh[i];
        }
      });
    } catch (_) {}
  }

  Future<void> _loadMore() async {
    if (_more || _loading || _items.length >= _total || _searching) return;
    _more = true;
    try {
      final r = jsonDecode((await http.get(_uri(offset: _items.length)).timeout(const Duration(seconds: 30))).body) as Map<String, dynamic>;
      _items.addAll((r['items'] as List).map((e) => _Item(e as Map<String, dynamic>)));
      if (mounted) setState(() {});
    } catch (_) {}
    _more = false;
  }

  void _setView(String v) {
    HapticFeedback.selectionClick();
    _view = v == _view ? widget.initialView : v;
    _items.clear();
    _load();
  }

  void _toggleTag(String t) {
    HapticFeedback.selectionClick();
    if (!_tags.remove(t)) _tags.add(t);
    _items.clear();
    _load();
  }

  Future<void> _loadPeople() async {
    if (_streamers.isNotEmpty) return;
    _peopleFailed = false;
    try {
      final r = jsonDecode((await http.get(Uri.parse('$kViceFinderBase/api/sr/streamers')).timeout(const Duration(seconds: 60))).body) as Map<String, dynamic>;
      _streamers = (r['streamers'] as List).cast<Map<String, dynamic>>();
      _log('people loaded ${_streamers.length}');
    } catch (e) {
      _peopleFailed = true;
      _log('people FAILED $e');
    }
    if (mounted) setState(() {});
  }

  void _openSearch() {
    HapticFeedback.selectionClick();
    setState(() => _searching = true);
    _loadPeople();
  }

  void _closeSearch() {
    setState(() => _searching = false);
    FocusManager.instance.primaryFocus?.unfocus();
  }

  void _pickPerson(String name) {
    HapticFeedback.selectionClick();
    _log('person picked $name');
    _search.clear();
    _q = '';
    _who = name;
    _searching = false;
    _items.clear();
    FocusManager.instance.primaryFocus?.unfocus();
    _load();
  }

  void _back() {
    if (_searching) {
      _closeSearch();
    } else if (_who.isNotEmpty && widget.initialWho == null) {
      _who = '';
      _items.clear();
      _load();
    } else {
      Navigator.of(context).maybePop();
    }
  }

  Future<void> _open(_Item it) async {
    if (_opening != null) return;
    HapticFeedback.lightImpact();
    setState(() => _opening = it.id);
    try {
      final r = jsonDecode((await http
              .post(Uri.parse('$kViceFinderBase/api/sr/open'), headers: {'Content-Type': 'application/json'}, body: jsonEncode({'rid': it.id, 'from': it.resume}))
              .timeout(const Duration(seconds: 30)))
          .body) as Map<String, dynamic>;
      final vid = r['id'] as String?;
      if (vid == null) throw Exception(r['error'] ?? 'no id');
      if (!mounted) return;
      ViceFinderFloat.openNativeFrom(context, vid, 0, slot: 'sr');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Could not open that recording: $e'), behavior: SnackBarBehavior.floating));
      }
    }
    if (mounted) setState(() => _opening = null);
  }

  static String _dur(double s) {
    final t = s.round();
    final h = t ~/ 3600, m = (t % 3600) ~/ 60, x = t % 60;
    return h > 0 ? '$h:${m.toString().padLeft(2, '0')}:${x.toString().padLeft(2, '0')}' : '$m:${x.toString().padLeft(2, '0')}';
  }

  // seconds -> "42m" / "1h 5m"
  static String _mins(int sec) {
    final m = (sec / 60).round();
    if (m < 1) return '<1m';
    return m >= 60 ? '${m ~/ 60}h${m % 60 == 0 ? '' : ' ${m % 60}m'}' : '${m}m';
  }

  // the server sends UTC times without a zone mark: read them as UTC (reading them as local was the "1m ago" bug)
  static String _ago(String iso) {
    if (iso.isEmpty) return '';
    final hasZone = iso.endsWith('Z') || RegExp(r'[+-]\d\d:?\d\d$').hasMatch(iso);
    final d = DateTime.tryParse(hasZone ? iso : '${iso}Z');
    if (d == null) return '';
    final diff = DateTime.now().toUtc().difference(d);
    if (diff.inMinutes < 1) return 'just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
    if (diff.inHours < 24) return diff.inHours == 1 ? '1 hour ago' : '${diff.inHours} hours ago';
    if (diff.inDays < 7) return diff.inDays == 1 ? '1 day ago' : '${diff.inDays} days ago';
    final l = d.toLocal();
    const mo = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${mo[l.month - 1]} ${l.day}${l.year == DateTime.now().year ? '' : ', ${l.year}'}';
  }

  static Color _platformColor(String p) => const Color(0x99000000);

  @override
  Widget build(BuildContext context) {
    final pad = MediaQuery.of(context).padding;
    return ViceBackGuard(child: Scaffold(
      backgroundColor: bg,
      body: Column(children: [
        if (!widget.embedded)
          Container(
          padding: EdgeInsets.fromLTRB(6, (widget.embedded ? 0 : pad.top) + 4, 6, 6),
          child: Row(children: [
            if (!widget.embedded) IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20, color: Colors.white), onPressed: _back) else const SizedBox(width: 8),
            Expanded(
              child: _searching
                  ? Container(
                      height: 40,
                      decoration: BoxDecoration(color: const Color(0xFF16161F), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFF24242F))),
                      child: TextField(
                        controller: _search,
                        autofocus: true,
                        style: const TextStyle(color: Colors.white, fontSize: 15),
                        cursorColor: accent,
                        textInputAction: TextInputAction.search,
                        decoration: const InputDecoration(
                          hintText: 'Search people or titles',
                          hintStyle: TextStyle(color: Color(0xFF6B6F85)),
                          prefixIcon: Icon(Icons.search_rounded, color: Color(0xFF6B6F85), size: 20),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 9),
                        ),
                        onChanged: (v) => setState(() {}),
                        onSubmitted: (v) {
                          final t = v.trim().toLowerCase();
                          final hit = t.isEmpty ? null : _streamers.where((s) => '${s['name']}'.toLowerCase().contains(t)).toList();
                          if (hit != null && hit.isNotEmpty) {
                            // the best match: exact name first, otherwise the first person containing the words
                            hit.sort((a, b) => ('${a['name']}'.toLowerCase() == t ? 0 : 1).compareTo('${b['name']}'.toLowerCase() == t ? 0 : 1));
                            _pickPerson('${hit.first['name']}');
                            return;
                          }
                          _q = v.trim();
                          _searching = false;
                          _items.clear();
                          _load();
                        },
                      ),
                    )
                  : ShaderMask(
                      shaderCallback: (r) => const LinearGradient(colors: [Colors.white, Color(0xFFF1F1F4)]).createShader(r),
                      child: Text(_who.isNotEmpty ? _who : 'StreamRecorder', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: -0.5)),
                    ),
            ),
            if (!_searching) IconButton(icon: const Icon(Icons.search_rounded, color: Colors.white, size: 26), onPressed: _openSearch),
            if (!_searching) IconButton(icon: const Icon(Icons.refresh_rounded, color: Colors.white70), onPressed: _load),
            if (_searching) TextButton(onPressed: _closeSearch, child: const Text('Cancel', style: TextStyle(color: accent, fontWeight: FontWeight.w700))),
          ]),
        ),
        if (_searching)
          Expanded(child: _peopleList(pad))
        else ...[
          if (_q.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
              child: Align(
                alignment: Alignment.centerLeft,
                child: _pill('✕ “$_q”', true, () {
                  _search.clear();
                  _q = '';
                  _items.clear();
                  _load();
                }),
              ),
            ),
          if (!widget.hideViews) ...[
            SizedBox(
              height: 38,
              child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16), children: [
                for (final (k, l) in views) _pill(l, _view == k, () => _setView(k)),
              ]),
            ),
            const SizedBox(height: 8),
          ],
          Expanded(child: _body(pad)),
        ],
      ]),
    ));
  }

  Widget _peopleList(EdgeInsets pad) {
    final q = _search.text.trim().toLowerCase();
    final list = q.isEmpty ? _streamers : _streamers.where((s) => '${s['name']}'.toLowerCase().contains(q)).toList();
    if (_streamers.isEmpty) {
      return Center(
        child: _peopleFailed
            ? Column(mainAxisSize: MainAxisSize.min, children: [
                const Text('Could not load the people list.', style: TextStyle(color: Colors.white54)),
                const SizedBox(height: 12),
                _pill('Try again', true, _loadPeople),
              ])
            : const SizedBox(width: 26, height: 26, child: CircularProgressIndicator(strokeWidth: 2.6, color: accent)),
      );
    }
    return ListView.builder(
      padding: EdgeInsets.fromLTRB(16, 4, 16, pad.bottom + 30),
      itemCount: list.length + (q.isEmpty ? 0 : 1),
      itemBuilder: (_, i) {
        if (q.isNotEmpty && i == 0) {
          return InkWell(
            onTap: () {
              _q = _search.text.trim();
              _searching = false;
              _items.clear();
              FocusManager.instance.primaryFocus?.unfocus();
              _load();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(children: [
                const Icon(Icons.search_rounded, color: accent),
                const SizedBox(width: 14),
                Expanded(child: Text('Search titles for “${_search.text.trim()}”', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15))),
              ]),
            ),
          );
        }
        final s = list[i - (q.isEmpty ? 0 : 1)];
        return InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => _pickPerson('${s['name']}'),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(children: [
              ClipRRect(borderRadius: BorderRadius.circular(26), child: SizedBox(width: 52, height: 52, child: ViceOneFrame('${s['thumb']}', fill: true))),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('${s['name']}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 2),
                  Row(children: [
                    Container(width: 7, height: 7, decoration: BoxDecoration(color: _platformColor('${s['platform']}'), shape: BoxShape.circle)),
                    const SizedBox(width: 6),
                    Text('${s['platform']} · ${s['n']} recordings', style: const TextStyle(color: Color(0xFF8A8FA3), fontSize: 12.5)),
                  ]),
                ]),
              ),
              const Icon(Icons.chevron_right_rounded, color: Color(0xFF4A4E62)),
            ]),
          ),
        );
      },
    );
  }

  Widget _pill(String t, bool on, VoidCallback f, {bool outline = false}) => GestureDetector(
        onTap: f,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          margin: const EdgeInsets.only(right: 8),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          alignment: Alignment.center,
          decoration: BoxDecoration(color: on ? accent : const Color(0xFF1B1B22), borderRadius: BorderRadius.circular(19)),
          child: Text(t, style: TextStyle(color: on ? Colors.white : Colors.white70, fontWeight: FontWeight.w600, fontSize: 13.5)),
        ),
      );

  Widget _body(EdgeInsets pad) {
    if (_loading && _items.isEmpty) return _skeleton();
    if (_err != null) {
      return Center(child: Padding(padding: const EdgeInsets.all(30), child: Text(_err!, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white60))));
    }
    if (_items.isEmpty) {
      final filtered = _tags.isNotEmpty || _q.isNotEmpty || _view != widget.initialView;
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(
              _refreshing
                  ? 'Loading your recordings…'
                  : (_tags.isNotEmpty ? 'None of ${_who.isNotEmpty ? "$_who\'s" : "the"} read recordings have that yet.' : 'Nothing here yet.'),
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white54),
            ),
            if (filtered && !_refreshing) ...[
              const SizedBox(height: 14),
              _pill('Clear filters', true, () {
                _tags.clear();
                _q = '';
                _search.clear();
                _view = widget.initialView;
                _items.clear();
                _load();
              }),
            ],
          ]),
        ),
      );
    }
    return RefreshIndicator(
      color: accent,
      backgroundColor: const Color(0xFF16161F),
      onRefresh: _load,
      child: CustomScrollView(
        controller: _scroll,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          if (_showRecentRow) SliverToBoxAdapter(child: _recentCreators()),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(14, 2, 14, pad.bottom + 30),
            // YouTube-style: a 16:9 picture on top, two per row, text under it
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 14, crossAxisSpacing: 12, mainAxisExtent: (MediaQuery.of(context).size.width - 40) / 2 * 9 / 16 + 62),
              delegate: SliverChildBuilderDelegate((_, i) => _card(_items[i]), childCount: _items.length),
            ),
          ),
        ],
      ),
    );
  }

  // "Recently added" by creator: creators with the newest recordings, each with a picture from one of their streams. Tap = their videos.
  bool get _showRecentRow => widget.embedded && _who.isEmpty && _q.isEmpty && _view == 'recent' && !widget.hideViews && _recentCreatorList().isNotEmpty;

  List<Map<String, dynamic>> _recentCreatorList() {
    final l = _streamers.where((e) => '${e['last'] ?? ''}'.isNotEmpty && '${e['last']}' != '9999' && (((e['n'] ?? 1) as num) > 0)).toList();
    l.sort((a, b) => '${b['last']}'.compareTo('${a['last']}'));
    return l.take(16).toList();
  }

  Widget _recentCreators() {
    final l = _recentCreatorList();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Padding(padding: EdgeInsets.fromLTRB(16, 4, 16, 6), child: Text('Recently added', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w600, fontSize: 13))),
      SizedBox(
        height: 124,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          itemCount: l.length,
          itemBuilder: (_, i) {
            final e = l[i];
            final name = '${e['name']}';
            return GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ViceCreatorPage.sr(name: name, platform: '${e['platform'] ?? ''}', thumb: '${e['thumb']}')));
              },
              child: Container(
                width: 150,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  ClipRRect(borderRadius: BorderRadius.circular(10), child: SizedBox(width: 150, height: 84, child: ViceOneFrame('${e['thumb']}'))),
                  const SizedBox(height: 5),
                  Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12.5)),
                  Text(_ago('${e['last']}'), maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFF8A8FA3), fontSize: 11)),
                ]),
              ),
            );
          },
        ),
      ),
      const SizedBox(height: 6),
    ]);
  }

  Widget _img(String url, int w) => Image.network(
        url,
        fit: BoxFit.cover,
        cacheWidth: w * 2,
        gaplessPlayback: true,
        frameBuilder: (c, child, frame, sync) => AnimatedOpacity(opacity: frame == null ? 0 : 1, duration: const Duration(milliseconds: 260), child: child),
        errorBuilder: (_, __, ___) => Container(color: const Color(0xFF1B1B26), child: const Icon(Icons.movie_outlined, color: Color(0xFF3A3E52))),
      );

  Widget _badge(String t, Color c, {IconData? icon, Color fg = Colors.black}) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(6)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (icon != null) ...[Icon(icon, size: 11, color: fg), const SizedBox(width: 3)],
          Text(t, style: TextStyle(color: fg, fontSize: 11, fontWeight: FontWeight.w600)),
        ]),
      );

  // recordings whose card is on screen: the server makes their first 12 seconds ahead of time, so opening one starts at once
  final Set<String> _warmSeen = {};
  final List<String> _warmPending = [];
  Timer? _warmT;
  void _warmQ(String id) {
    final v = id.startsWith('sr') ? id : 'sr$id';
    if (_warmSeen.length >= 60 || !_warmSeen.add(v)) return;
    _warmPending.add(v);
    _warmT ??= Timer(const Duration(milliseconds: 1500), () {
      _warmT = null;
      final ids = _warmPending.reversed.take(6).toList();
      _warmPending.clear();
      if (ids.isEmpty) return;
      http.get(Uri.parse('$kViceFinderBase/api/sr/live/warm?v=${ids.join('&v=')}')).timeout(const Duration(seconds: 10)).catchError((_) => http.Response('', 500));
    });
  }

  Widget _card(_Item it) {
    _warmQ(it.id);
    final opening = _opening == it.id;
    final resumeFrac = it.duration > 0 && it.resume > 0 ? (it.resume / it.duration).clamp(0.0, 1.0) : 0.0;
    final soon = it.daysLeft != null && it.daysLeft! < 3;
    final fav = _favs.contains(it.streamer.toLowerCase());
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _open(it),
      onLongPress: () {},
      child: AnimatedScale(
        scale: opening ? 0.97 : 1,
        duration: const Duration(milliseconds: 140),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: ViceHoldPreview(
                vid: it.id,
                previewUrl: '$kViceFinderBase/api/sr/preview/${it.id}',
                kickUrl: '$kViceFinderBase/api/sr/preview/${it.id}?now=1',
                child: Stack(fit: StackFit.expand, children: [
                  ViceOneFrame(it.thumb),
                  const DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, stops: [0.6, 1], colors: [Color(0x00000000), Color(0xAA000000)]))),
                  if (soon) Positioned(right: 8, top: 8, child: _badge(it.daysLeft! < 1 ? 'Last day' : '${it.daysLeft!.floor()}d left', const Color(0xB0000000), fg: Colors.white)),
                  Positioned(right: 6, bottom: 6, child: _badge(_dur(it.duration), const Color(0xCC000000), fg: Colors.white)),
                  if (resumeFrac > 0) Positioned(left: 0, right: 0, bottom: 0, child: LinearProgressIndicator(value: resumeFrac, minHeight: 3, color: accent, backgroundColor: const Color(0x44FFFFFF))),
                  if (opening) const Positioned.fill(child: ColoredBox(color: Color(0x88000000), child: Center(child: SizedBox(width: 26, height: 26, child: CircularProgressIndicator(strokeWidth: 2.6, color: accent))))),
                ]),
              ),
            ),
          ),
          const SizedBox(height: 7),
          Row(children: [
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ViceCreatorPage.sr(name: it.streamer, platform: it.platform, thumb: it.thumb))),
                child: Text(it.streamer, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14.5)),
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _toggleFav(it.streamer),
              child: Padding(padding: const EdgeInsets.fromLTRB(8, 2, 2, 2), child: Icon(fav ? Icons.star_rounded : Icons.star_outline_rounded, size: 20, color: fav ? const Color(0xFFF1F1F4) : const Color(0xFF6B6F85))),
            ),
          ]),
          Text([if (it.platform.isNotEmpty) it.platform, if (it.title.isNotEmpty) it.title, _ago(it.at)].where((e) => e.isNotEmpty).join(' · '), maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFF8A8FA3), fontSize: 11.5)),
        ]),
      ),
    );
  }

  Widget _skeleton() => GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(14, 2, 14, 0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 16, crossAxisSpacing: 12, childAspectRatio: 0.83),
        itemCount: 6,
        itemBuilder: (_, __) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Container(decoration: BoxDecoration(color: const Color(0xFF16161F), borderRadius: BorderRadius.circular(16)))),
          const SizedBox(height: 8),
          Container(height: 11, width: 90, decoration: BoxDecoration(color: const Color(0xFF16161F), borderRadius: BorderRadius.circular(5))),
          const SizedBox(height: 5),
          Container(height: 9, width: 60, decoration: BoxDecoration(color: const Color(0xFF12121A), borderRadius: BorderRadius.circular(5))),
        ]),
      );
}
