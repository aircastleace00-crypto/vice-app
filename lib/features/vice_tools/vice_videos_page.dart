import 'dart:async';
import 'dart:math' as math;
import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

import 'package:shared_preferences/shared_preferences.dart';

import 'vice_card_preview.dart';
import 'vice_style.dart';
import 'vice_yt_shell.dart';
import 'vice_logo.dart';
import 'vice_creator_page.dart';
import 'vice_finder_float.dart';
import 'vice_lists.dart';
import 'vice_native_player.dart';
import 'vice_sr_page.dart';
import 'saved_search_page.dart';

/// One "Videos" screen (Library and StreamRecorder merged): search on top, a row of chips (Home, Recordings, Favorites, Watch later, Expiring)
/// that you can also swipe between, and on Home one card per creator (a collage of their newest pictures), most-watched creators first.
class ViceVideosPage extends StatefulWidget {
  /// which player side the Videos screen is on right now ('lib' = Library, 'sr' = StreamRecorder); the Saved/Videos switch uses it to bring back the right video
  static String currentSlot = 'lib';
  /// the bottom bar + button opens the add sheet through this
  static VoidCallback? addHook;
  const ViceVideosPage({super.key, this.initialQuery, this.initialTab = 0});
  final String? initialQuery;
  final int initialTab;
  @override
  State<ViceVideosPage> createState() => _ViceVideosPageState();
}


class _ViceVideosPageState extends State<ViceVideosPage> with SingleTickerProviderStateMixin {
  static const bg = VC.bg;
  static const accent = VC.accent;
  // the chips; each one is also a page you can swipe to. 0 = Home (creators + your saved videos), the rest are StreamRecorder views.
  static const _pages = <(String, String)>[('home', 'Library'), ('finds', 'Finds'), ('recent', 'StreamRecorder'), ('yt', 'YouTube')];
  late final TabController _tabs = TabController(length: _pages.length, vsync: this, initialIndex: widget.initialTab.clamp(0, _pages.length - 1))..addListener(_onTab);
  final List<GlobalKey> _chipKeys = List.generate(_pages.length, (_) => GlobalKey());
  final Set<String> _favs = {};
  final _search = TextEditingController();
  final _focus = FocusNode();
  List<String> _recent = [];
  final List<LibVideo> _all = [];     // saved videos (no StreamRecorder queue items)
  final List<LibVideo> _raw = [];     // everything, for the "Recently watched" row
  String _lastSlot = 'lib';
  Map<String, dynamic> _jobs = {};
  bool _loading = true;
  String? _err;
  Timer? _poll;
  String _q = '';
  List<Map<String, dynamic>> _people = [];
  String? _upMsg; // banner text while getting/uploading a video
  bool _translateNext = false;   // the files being picked are translated as soon as they are uploaded
  String? _lastUpId;
  double? _upFrac; // null = indeterminate
  bool _upErr = false;


  // Swiping between Home and the StreamRecorder pages: each side keeps its own video; the other side's is parked and this side's comes back in the corner.
  int _prevTab = -1;
  void _onTab() {
    if (!mounted) return;
    if (_prevTab >= 0 && !_tabs.indexIsChanging && _tabs.index != _prevTab) {
      _search.clear();
      _q = '';
      _group = null;
    }
    if (!_tabs.indexIsChanging) _prevTab = _tabs.index;
    setState(() {});
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final c = _chipKeys[_tabs.index].currentContext;
      if (c != null) Scrollable.ensureVisible(c, alignment: 0.5, duration: const Duration(milliseconds: 220), curve: Curves.easeOut);
    });
    if (_tabs.indexIsChanging) return;
    ViceYt.tab.value = _tabs.index == 1 ? 3 : 1;
    final slot = _tabs.index == 0 ? 'lib' : _tabs.index == 1 ? 'saved' : 'sr';
    if (slot == _lastSlot) return;
    _lastSlot = slot;
    ViceVideosPage.currentSlot = slot;
    ViceFinderFloat.showSlot(slot);
  }

  @override
  void initState() {
    super.initState();
    if (widget.initialQuery != null) {
      _q = widget.initialQuery!;
      _search.text = _q;
    }
    _lastSlot = widget.initialTab == 0 ? 'lib' : widget.initialTab == 1 ? 'saved' : 'sr';
    ViceYt.tab.value = widget.initialTab == 1 ? 3 : 1;
    ViceVideosPage.currentSlot = _lastSlot;
    _focus.addListener(() { if (mounted) setState(() {}); });
    SharedPreferences.getInstance().then((p) { if (mounted) setState(() => _recent = p.getStringList('vice_recent_searches') ?? []); }).catchError((_) {});
    ViceVideosPage.addHook = _addSheet;
    _load();
    _loadPeople();
    _loadFavs();
    ViceLists.i.addListener(_listsChanged);
    ViceLists.i.refresh();
    ViceLists.i.ensure();
    _poll = Timer.periodic(const Duration(seconds: 4), (_) => _load(quiet: true));
  }

  void _listsChanged() { if (mounted) setState(() {}); }

  @override
  void dispose() {
    if (ViceVideosPage.addHook == _addSheet) ViceVideosPage.addHook = null;
    ViceLists.i.removeListener(_listsChanged);
    _poll?.cancel();
    _tabs.dispose();
    _search.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _remember(String q) async {
    q = q.trim();
    if (q.isEmpty) return;
    _recent = [q, ..._recent.where((e) => e.toLowerCase() != q.toLowerCase())].take(8).toList();
    try {
      (await SharedPreferences.getInstance()).setStringList('vice_recent_searches', _recent);
    } catch (_) {}
  }

  Widget _recentSearches() {
    if (!_focus.hasFocus || _q.isNotEmpty || _recent.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: 38,
      child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 14), children: [
        for (final r in _recent)
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ActionChip(
              avatar: const Icon(Icons.history, size: 16, color: Colors.white54),
              label: Text(r, style: const TextStyle(color: Colors.white70, fontSize: 12.5)),
              backgroundColor: const Color(0xFF16161F),
              side: const BorderSide(color: Color(0xFF24242F)),
              onPressed: () {
                _search.text = r;
                setState(() => _q = r);
                _focus.unfocus();
              },
            ),
          ),
      ]),
    );
  }

  Future<void> _loadPeople() async {
    try {
      final r = jsonDecode((await http.get(Uri.parse('$kViceFinderBase/api/sr/streamers')).timeout(const Duration(seconds: 60))).body) as Map<String, dynamic>;
      if (!mounted) return;
      setState(() {
        _people = (r['streamers'] as List).cast<Map<String, dynamic>>();
        for (final e in _people) {
          if (e['fav'] == true) _favs.add('${e['name']}'.toLowerCase());
        }
      });
    } catch (_) {
      if (mounted) Future<void>.delayed(const Duration(seconds: 8), _loadPeople);
    }
  }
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

  Future<void> _load({bool quiet = false}) async {
    if (quiet && (_tabs.index != 0 || !mounted)) return;   // only Home shows your own videos
    try {
      final r = jsonDecode((await http.get(Uri.parse('$kViceFinderBase/api/videos')).timeout(const Duration(seconds: 30))).body) as Map<String, dynamic>;
      final v = (r['videos'] as List).map((e) => LibVideo(e as Map<String, dynamic>)).toList();
      if (!mounted) return;
      setState(() {
        _raw
          ..clear()
          ..addAll(v);
        _all
          ..clear()
          ..addAll(v.where((e) => e.origin != 'queue'));
        _jobs = (r['jobs'] as Map?)?.cast<String, dynamic>() ?? {};
        _err = null;
        _loading = false;
      });
    } catch (e) {
      if (!mounted || quiet) return;
      setState(() {
        _err = 'Could not load your videos.';
        _loading = false;
      });
    }
  }

  List<LibVideo> get _shown {
    final l = _all.where((v) {
      if (_q.isEmpty) return true;
      final s = '${v.title} ${v.creator} ${v.site}'.toLowerCase();
      return _q.toLowerCase().split(' ').where((w) => w.isNotEmpty).every(s.contains);
    }).toList();
    l.sort((a, b) => b.added.compareTo(a.added));
    return l;
  }

  List<MapEntry<String, dynamic>> get _pending => _jobs.entries.where((e) {
        final j = e.value as Map;
        final st = '${j['state']}';
        return (st == 'queued' || st == 'working') && ['link', 'file', 'fetch'].contains('${j['kind']}') && !_all.any((v) => v.id == e.key);
      }).toList();

  void _say(String m) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(m), behavior: SnackBarBehavior.floating, duration: const Duration(seconds: 4)));
  }

  Future<void> _addLink() async {
    final c = TextEditingController();
    final url = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF16161F),
        title: const Text('Add a link'),
        content: TextField(controller: c, autofocus: true, keyboardType: TextInputType.url, decoration: const InputDecoration(hintText: 'X, StreamRecorder, TikTok, a video link...')),
        actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')), TextButton(onPressed: () => Navigator.pop(ctx, c.text.trim()), child: const Text('Add'))],
      ),
    );
    if (url == null || url.isEmpty) return;
    try {
      final r = await http.post(Uri.parse('$kViceFinderBase/api/add/link'), headers: {'Content-Type': 'application/json'}, body: jsonEncode({'url': url})).timeout(const Duration(seconds: 30));
      if (r.statusCode >= 400) throw r.body;
      _say('Added. It shows up here as soon as it starts.');
      _load();
    } catch (e) {
      _say('Could not add that link: $e');
    }
  }

  Future<void> _translateLink() async {
    final c = TextEditingController();
    final url = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF16161F),
        title: const Text('Translate a link'),
        content: TextField(controller: c, autofocus: true, keyboardType: TextInputType.url, decoration: const InputDecoration(hintText: 'X, TikTok, a video link...')),
        actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')), TextButton(onPressed: () => Navigator.pop(ctx, c.text.trim()), child: const Text('Translate'))],
      ),
    );
    if (url == null || url.isEmpty) return;
    await ViceLists.i.translateUrl(url);
    _say('Added to the translate queue. The bar below shows its progress.');
  }

  // Every upload step is also written to the server's client log (search "UPLOAD"), so a failure leaves a trace.
  void _upLog(String m) {
    http.post(Uri.parse('$kViceFinderBase/api/clientlog'), headers: {'Content-Type': 'text/plain'}, body: jsonEncode({'m': 'UPLOAD $m', 'ua': 'app', 'page': 'videos'})).catchError((_) => http.Response('', 0));
  }

  String _errText(Object e) {
    var s = '$e';
    try {
      final j = jsonDecode(s);
      if (j is Map && j['error'] != null) s = '${j['error']}';
    } catch (_) {}
    return s;
  }

  /// Uploads one file. Returns null on success, or the error text.
  Future<String?> _uploadFile(File f, String name, {String prefix = ''}) async {
    try {
      final len = await f.length();
      _upLog('start $name ${len ~/ 1000000} MB');
      if (mounted) setState(() { _upMsg = '${prefix}Uploading $name ...'; _upFrac = 0; _upErr = false; });
      final req = http.StreamedRequest('PUT', Uri.parse('$kViceFinderBase/api/add/file?name=${Uri.encodeQueryComponent(name)}'));
      req.contentLength = len;
      req.headers['Content-Type'] = 'application/octet-stream';
      var sent = 0;
      var lastUi = DateTime.now();
      // addStream waits for the network, so a multi-GB video is never piled up in the phone's memory.
      final counted = f.openRead().map((c) {
        sent += c.length;
        final n = DateTime.now();
        if (mounted && len > 0 && n.difference(lastUi).inMilliseconds > 250) {
          lastUi = n;
          setState(() => _upFrac = (sent / len).clamp(0.0, 1.0));
        }
        return c;
      });
      final respF = req.send();
      final pump = () async {
        await req.sink.addStream(counted);
        await req.sink.close();
      }();
      pump.catchError((_) {});
      final resp = await respF.timeout(const Duration(hours: 2));
      final body = await resp.stream.bytesToString();
      if (resp.statusCode >= 400) throw body;
      try { _lastUpId = (jsonDecode(body) as Map)['id']?.toString(); } catch (_) { _lastUpId = null; }
      _upLog('done $name');
      return null;
    } catch (e) {
      final t = _errText(e);
      _upLog('FAILED $name: $t');
      return t;
    }
  }

  /// Uploads several videos one after another and shows "(2 of 5)" progress; one failure does not stop the rest.
  Future<void> _uploadMany(List<({String path, String name})> items) async {
    if (items.isEmpty) {
      if (mounted) setState(() => _upMsg = null);
      return;
    }
    final fails = <String>[];
    var ok = 0;
    for (var i = 0; i < items.length; i++) {
      final it = items[i];
      final pre = items.length > 1 ? '(${i + 1} of ${items.length}) ' : '';
      final err = await _uploadFile(File(it.path), it.name.isEmpty ? 'video.mp4' : it.name, prefix: pre);
      if (err == null) {
        ok++;
        if (_translateNext && _lastUpId != null) ViceLists.i.translate(_lastUpId!);
        _load();
      } else {
        fails.add('${it.name}: $err');
      }
    }
    if (!mounted) return;
    if (fails.isEmpty) {
      final tr = _translateNext;
      _translateNext = false;
      setState(() { _upMsg = tr ? (ok == 1 ? 'Uploaded. Translating it now: watch the bar below.' : 'Uploaded $ok videos. Translating them now.') : ok == 1 ? 'Uploaded. It now shows in Library.' : 'Uploaded all $ok videos. They now show in Library.'; _upFrac = 1; _upErr = false; });
      Future<void>.delayed(const Duration(seconds: 6), () { if (mounted && !_upErr && (_upFrac ?? 0) >= 1) setState(() => _upMsg = null); });
    } else {
      _translateNext = false;
      setState(() { _upMsg = 'Uploaded $ok of ${items.length}. Failed: ${fails.join(' | ')}'; _upErr = true; _upFrac = null; });
    }
  }

  Future<void> _addPhotos() async {
    // iOS copies the chosen videos out of Photos before it returns; that can take a while, so show it.
    if (mounted) setState(() { _upMsg = 'Getting the videos from Photos (long videos take a minute) ...'; _upFrac = null; _upErr = false; });
    try {
      // "current" = hand over the video exactly as stored (no re-encoding by iOS). The default re-encodes every video first,
      // which for long recordings takes forever and was the reason uploads never started.
      final fs = await FilePicker.pickFiles(
        type: FileType.video,
        darwinOptions: const DarwinOptions(assetRepresentationMode: DarwinAssetRepresentationMode.current),
      );
      _upLog('photos picked ${fs.length}');
      await _uploadMany([for (final f in fs) if (f.path != null) (path: f.path!, name: f.name)]);
    } catch (e) {
      _upLog('photos pick FAILED $e');
      if (mounted) setState(() { _upMsg = 'Could not read the videos from Photos: $e. Try From Files.'; _upErr = true; _upFrac = null; });
    }
  }

  Future<void> _addFiles() async {
    try {
      // the real Files browser (iCloud Drive, On My iPhone, ...): no Photos conversion involved
      final fs = await FilePicker.pickFiles(type: FileType.custom, allowedExtensions: const ['mp4', 'mov', 'm4v', 'mkv', 'webm', 'avi', 'ts']);
      _upLog('files picked ${fs.length}');
      await _uploadMany([for (final f in fs) if (f.path != null) (path: f.path!, name: f.name)]);
    } catch (e) {
      _upLog('files pick FAILED $e');
      if (mounted) setState(() { _upMsg = 'Could not pick those files: $e'; _upErr = true; _upFrac = null; });
    }
  }

  void _addSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF16161F),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
      builder: (ctx) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const SizedBox(height: 8),
          ListTile(leading: const Icon(Icons.link), title: const Text('Paste a link'), onTap: () { Navigator.pop(ctx); _addLink(); }),
          ListTile(leading: const Icon(Icons.photo_library_outlined), title: const Text('From Photos'), onTap: () { Navigator.pop(ctx); _addPhotos(); }),
          ListTile(leading: const Icon(Icons.folder_open), title: const Text('From Files'), onTap: () { Navigator.pop(ctx); _addFiles(); }),
          const Divider(height: 1, color: Color(0xFF24242F)),
          ListTile(leading: const Icon(Icons.translate_rounded), title: const Text('Translate a link'), subtitle: const Text('Saves it, then makes an English copy', style: TextStyle(color: Colors.white54, fontSize: 12)), onTap: () { Navigator.pop(ctx); _translateLink(); }),
          ListTile(leading: const Icon(Icons.translate_rounded), title: const Text('Translate from Photos'), onTap: () { Navigator.pop(ctx); _translateNext = true; _addPhotos(); }),
          ListTile(leading: const Icon(Icons.translate_rounded), title: const Text('Translate from Files'), onTap: () { Navigator.pop(ctx); _translateNext = true; _addFiles(); }),
          const SizedBox(height: 8),
        ]),
      ),
    );
  }

  Widget _pendingRow(MapEntry<String, dynamic> e) {
    final j = e.value as Map;
    final pct = ((j['pct'] ?? 0) as num).toDouble();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: const Color(0xFF16161F), borderRadius: BorderRadius.circular(12)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Adding... ${pct.round()}%', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          LinearProgressIndicator(value: pct > 0 ? pct / 100 : null, color: accent, backgroundColor: const Color(0x33FFFFFF)),
          const SizedBox(height: 4),
          Text('${j['msg'] ?? ''}', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white54, fontSize: 12)),
        ]),
      ),
    );
  }

  // ---------------------------------------------------------------- creators (one card each)
  // Minutes watched per creator, from the play positions the server already keeps for every video you opened (Library and StreamRecorder
  // recordings alike). No new server call; it is the furthest point you reached in each video, added up per creator.
  Map<String, double> _watchSecs() {
    final w = <String, double>{};
    for (final v in _raw) {
      final k = v.creator.toLowerCase();
      if (k.isEmpty || k == 'unknown' || v.resume <= 5) continue;
      final s = v.duration > 0 ? (v.resume < v.duration ? v.resume : v.duration) : v.resume;
      w[k] = (w[k] ?? 0) + s;
    }
    return w;
  }

  // ---- Home = big source groups first (ThisVid, StreamRecorder, Camera roll ...); tap one to see everything from it
  String? _group;
  String _gsort = 'recent';          // recent / oldest / random (creators inside a group)
  int _gseed = DateTime.now().millisecondsSinceEpoch;
  // Only StreamRecorder and YouTube are grouped by creator; every other source opens as one flat list of videos.
  static const _groupDefs = <(String, String, IconData)>[
    ('watch', 'Watchlist', Icons.bookmark_border_rounded),
    ('translated', 'Translated', Icons.translate_rounded),
    ('sr', 'StreamRecorder', Icons.fiber_manual_record_outlined),
    ('thisvid', 'ThisVid', Icons.favorite_border_rounded),
    ('youtube', 'YouTube', Icons.smart_display_outlined),
    ('x', 'X', Icons.close_rounded),
    ('lpsg', 'LPSG', Icons.forum_outlined),
    ('iw', 'International Wanker', Icons.collections_outlined),
    ('camera', 'Camera roll and uploads', Icons.photo_library_outlined),
    ('links', 'Saved from links', Icons.link_rounded),
  ];

  // A video can sit in several groups (its source, plus Watchlist and Translated). Near-duplicate titles (same creator, same words
  // after dropping case, punctuation, resolution and part/copy numbers) are merged: only the newest one is kept in group views.
  Set<String>? _dupCache; int _dupLen = -1;
  static String _normTitle(String t) => t.toLowerCase().replaceAll(RegExp(r"\b(1080p|720p|480p|4k|hd|copy|part\s*\d+|\(\d+\))\b"), " ").replaceAll(RegExp(r"[^a-z0-9]+"), " ").trim();
  Set<String> _dupIds() {
    if (_dupCache != null && _dupLen == _all.length) return _dupCache!;
    final best = <String, LibVideo>{}; final dups = <String>{};
    for (final v in _all) {
      final t = _normTitle(v.title);
      if (t.length < 6) continue;
      final k = "${v.creator.toLowerCase()}|$t";
      final o = best[k];
      if (o == null) { best[k] = v; } else if (v.added > o.added) { dups.add(o.id); best[k] = v; } else { dups.add(v.id); }
    }
    _dupLen = _all.length; return _dupCache = dups;
  }
  Set<String> _vgrps(LibVideo v) => {_vgrp(v), if (ViceLists.i.watch.contains(v.id)) "watch"};
  bool _inGroup(LibVideo v, String key) => !_dupIds().contains(v.id) && _vgrps(v).contains(key);

  // which source a saved video came from
  String _vgrp(LibVideo v) {
    final site = v.site.toLowerCase();
    if (ViceLists.i.translated.contains(v.id)) return 'translated';
    if (v.rawTitle.contains('International Wanker Pack')) return 'iw';
    if (site.contains('streamrecorder')) return 'sr';
    if (site.contains('youtube')) return 'youtube';
    if (site.contains('twitter') || site == 'x') return 'x';
    if (v.origin == 'lpsg' || site.contains('lpsg')) return 'lpsg';
    if (v.origin == 'upload') return 'camera';
    return 'links';
  }

  // which source a creator card belongs to (only used for the StreamRecorder and YouTube creator grids)
  String _grpOf(_Cr c) {
    final p = c.platform.toLowerCase();
    if (p.contains('thisvid')) return 'thisvid';
    if (p.contains('youtube')) return 'youtube';
    if (p == 'x' || p.contains('twitter') || p.contains('x (')) return 'x';
    if (c.sr) return 'sr';
    final mine = _all.where((v) => v.creator.toLowerCase() == c.key).map(_vgrp).toSet();
    return mine.contains('youtube') ? 'youtube' : (mine.contains('sr') ? 'sr' : 'links');
  }

  Widget _groupTiles(List<_Cr> all) {
    final byCr = <String, List<_Cr>>{};
    for (final c in all) {
      (byCr[_grpOf(c)] ??= []).add(c);
    }
    final byVid = <String, List<LibVideo>>{};
    for (final v in _all) {
      for (final g in _vgrps(v)) { if (!_dupIds().contains(v.id)) (byVid[g] ??= []).add(v); }
    }
    byVid['watch'] = _all.where((v) => ViceLists.i.watch.contains(v.id)).toList();
    final tiles = <Widget>[];
    for (final g in _groupDefs) {
      final key = g.$1;
      final crs = byCr[key] ?? const <_Cr>[];
      final vids = [...(byVid[key] ?? const <LibVideo>[])]..sort((a, b) => b.added.compareTo(a.added));
      var count = 0;
      final thumbs = <String>[];
      String sub;
      if (key == 'sr' || key == 'youtube') {
        if (crs.isEmpty) continue;
        for (final c in crs) {
          count += c.count + c.saved;
        }
        final sorted = [...crs]..sort((a, b) => b.last.compareTo(a.last));
        for (final c in sorted) {
          final t = c.thumb.isNotEmpty ? c.thumb : (c.libThumbs.isNotEmpty ? c.libThumbs.first : '');
          if (t.isNotEmpty) thumbs.add(t);
          if (thumbs.length >= 3) break;
        }
        sub = '${crs.length} ${crs.length == 1 ? 'creator' : 'creators'} · $count videos';
      } else if (key == 'thisvid') {
        if (crs.isEmpty) continue;
        for (final c in crs) {
          count += c.count;
        }
        final sorted = [...crs]..sort((a, b) => b.last.compareTo(a.last));
        for (final c in sorted) {
          if (c.thumb.isNotEmpty) thumbs.add(c.thumb);
          if (thumbs.length >= 3) break;
        }
        sub = '$count videos';
      } else {
        if (vids.isEmpty) continue;
        count = vids.length;
        for (final v in vids.take(3)) {
          thumbs.add('$kViceFinderBase/api/video/${v.id}/thumb');
        }
        sub = '$count videos';
      }
      tiles.add(GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.selectionClick();
          if (key == 'sr' || key == 'youtube') {
            setState(() => _group = key);
          } else if (key == 'thisvid') {
            Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ViceCreatorPage.sr(name: g.$2, platform: 'ThisVid', who: 'platform:thisvid')));
          } else {
            Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ViceCreatorPage.lib(name: g.$2, platform: '', match: (v) => _inGroup(v, key))));
          }
        },
        child: Container(
          height: 118,
          margin: const EdgeInsets.fromLTRB(14, 0, 14, 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF2A1160), Color(0xFF16161F)]),
          ),
          clipBehavior: Clip.antiAlias,
          child: Row(children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 0, 8, 0),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(g.$3, color: Colors.white70, size: 22),
                  const SizedBox(height: 8),
                  Text(g.$2, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18)),
                  const SizedBox(height: 3),
                  Text(sub, style: const TextStyle(color: Color(0xFFB9B4D6), fontSize: 12.5)),
                ]),
              ),
            ),
            for (final t in thumbs.reversed)
              SizedBox(
                width: 62,
                height: 118,
                child: Image.network(t, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const ColoredBox(color: Color(0xFF1E1E28)), opacity: const AlwaysStoppedAnimation(0.9)),
              ),
          ]),
        ),
      ));
    }
    return Column(children: [const SizedBox(height: 14), ...tiles]);
  }

  List<_Cr> _creators() {
    final w = _watchSecs();
    final saved = <String, List<LibVideo>>{};
    for (final v in _all) {
      (saved[v.creator.toLowerCase()] ??= []).add(v);
    }
    for (final l in saved.values) {
      l.sort((a, b) => b.added.compareTo(a.added));
    }
    final out = <_Cr>[];
    final used = <String>{};
    for (final e in _people) {
      final n = ((e['n'] ?? 0) as num).toInt();
      if (n <= 0) continue;
      final name = '${e['name']}';
      final k = name.toLowerCase();
      if (!used.add(k)) continue;
      final sv = saved[k] ?? const <LibVideo>[];
      out.add(_Cr(name: name, key: k, platform: '${e['platform'] ?? ''}', thumb: '${e['thumb']}', count: n, saved: sv.length, last: viceParseUtc('${e['last'] ?? ''}') ?? 0, watch: w[k] ?? 0, sr: true, fav: _favs.contains(k) || e['fav'] == true, libThumbs: [for (final v in sv.take(3)) '$kViceFinderBase/api/video/${v.id}/thumb']));
    }
    saved.forEach((k, vs) {
      if (used.contains(k)) return;
      final c = <String, int>{};
      for (final v in vs) {
        if (v.site.isNotEmpty) c[v.site] = (c[v.site] ?? 0) + 1;
      }
      final plat = c.isEmpty ? '' : (c.entries.toList()..sort((a, b) => b.value.compareTo(a.value))).first.key;
      final unk = k == 'unknown' || k.isEmpty;
      out.add(_Cr(name: unk ? 'Unsorted' : vs.first.creator, key: k, platform: plat, thumb: '', count: 0, saved: vs.length, last: unk ? -1 : vs.first.added, watch: w[k] ?? 0, sr: false, fav: false, libThumbs: [for (final v in vs.take(3)) '$kViceFinderBase/api/video/${v.id}/thumb']));
    });
    return out;
  }

  void _openAll({required String title, bool pinnedOnly = false}) {
    FocusManager.instance.primaryFocus?.unfocus();
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ViceCreatorPage.lib(name: title, platform: '', match: (v) => !pinnedOnly || v.pinCount > 0, initialSort: pinnedOnly ? 'pinned' : 'latest')));
  }

  void _openCreator(_Cr c) {
    HapticFeedback.selectionClick();
    FocusManager.instance.primaryFocus?.unfocus();
    void sr() => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ViceCreatorPage.sr(name: c.name, platform: c.platform, thumb: c.thumb)));
    void lib() => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ViceCreatorPage.lib(name: c.name, platform: c.platform, match: (v) => v.creator.toLowerCase() == c.key)));
    if (c.sr && c.saved > 0) {
      showModalBottomSheet<void>(
        context: context,
        backgroundColor: const Color(0xFF16161F),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
        builder: (ctx) => SafeArea(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const SizedBox(height: 8),
            Padding(padding: const EdgeInsets.fromLTRB(20, 4, 20, 8), child: Align(alignment: Alignment.centerLeft, child: Text(c.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 17)))),
            ListTile(minVerticalPadding: 12, leading: const Icon(Icons.fiber_manual_record_outlined), title: Text('Recordings (${c.count})'), onTap: () { Navigator.pop(ctx); sr(); }),
            ListTile(minVerticalPadding: 12, leading: const Icon(Icons.bookmark_border_rounded), title: Text('Saved videos (${c.saved})'), onTap: () { Navigator.pop(ctx); lib(); }),
            const SizedBox(height: 8),
          ]),
        ),
      );
    } else if (c.sr) {
      sr();
    } else {
      lib();
    }
  }

  static String _watchLabel(double sec) {
    final m = (sec / 60).round();
    if (m < 1) return '<1 min watched';
    return m >= 60 ? '${m ~/ 60} h${m % 60 == 0 ? '' : ' ${m % 60} min'} watched' : '$m min watched';
  }

  Widget _creatorGrid(List<_Cr> l, {bool showWatch = false}) {
    final h = (MediaQuery.of(context).size.width - 40) / 2 * 9 / 16 + 62;
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 4),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 14, crossAxisSpacing: 12, mainAxisExtent: h),
        delegate: SliverChildBuilderDelegate(
          (_, i) {
            final c = l[i];
            return _CreatorCard(
              key: ValueKey('cr-${c.key}-${showWatch ? 'w' : 'a'}'),
              c: c,
              fav: _favs.contains(c.key),
              subtitle: showWatch ? _watchLabel(c.watch) : [if (c.sr) '${c.count} recording${c.count == 1 ? '' : 's'}', if (c.saved > 0) '${c.saved} saved', if (c.last > 0) viceAgo(c.last)].join(' · '),
              onTap: () => _openCreator(c),
              onFav: c.sr ? () => _toggleFav(c.name) : null,
            );
          },
          childCount: l.length,
        ),
      ),
    );
  }

  Widget _heading(String t, {String? sub}) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
          Text(t, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16)),
          if (sub != null) ...[const SizedBox(width: 8), Text(sub, style: const TextStyle(color: Color(0xFF8A8FA3), fontSize: 11.5))],
        ]),
      );

  // top row: what you watched last (updates as you watch)
  Widget _watchedRow() {
    final l = _raw.where((v) => v.watched != null).toList()..sort((a, b) => b.watched!.compareTo(a.watched!));
    final r = l.take(20).toList();
    if (r.isEmpty) return const SizedBox.shrink();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Padding(padding: EdgeInsets.fromLTRB(16, 6, 16, 6), child: Text('Recently watched', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16))),
      SizedBox(
        height: 130,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          itemCount: r.length,
          itemBuilder: (_, i) {
            final v = r[i];
            final frac = v.duration > 0 && v.resume > 0 ? (v.resume / v.duration).clamp(0.0, 1.0) : 0.0;
            return GestureDetector(
              onTap: () => ViceFinderFloat.openNativeFrom(context, v.id, v.resume > 5 && (v.duration <= 0 || v.resume < v.duration * 0.95) ? v.resume : 0, slot: 'lib'),
              child: Container(
                width: 156,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(11),
                    child: SizedBox(
                      width: 156,
                      height: 88,
                      child: Stack(fit: StackFit.expand, children: [
                        Image.network('$kViceFinderBase/api/video/${v.id}/thumb', fit: BoxFit.cover, cacheWidth: 320, gaplessPlayback: true, errorBuilder: (_, __, ___) => const ColoredBox(color: Color(0xFF1B1B25))),
                        if (frac > 0) Positioned(left: 0, right: 0, bottom: 0, child: LinearProgressIndicator(value: frac, minHeight: 3, color: accent, backgroundColor: const Color(0x44FFFFFF))),
                      ]),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(v.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 12.5, fontWeight: FontWeight.w600)),
                  Text(viceAgo(v.watched!), maxLines: 1, style: const TextStyle(color: Color(0xFF8A8FA3), fontSize: 11)),
                ]),
              ),
            );
          },
        ),
      ),
    ]);
  }

  Widget _quickChips() {
    final pins = _all.where((v) => v.pinCount > 0).length;
    Widget chip(IconData i, String t, VoidCallback f) => Padding(
          padding: const EdgeInsets.only(right: 8),
          child: ActionChip(
            avatar: Icon(i, size: 17, color: Colors.white70),
            label: Text(t, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
            backgroundColor: const Color(0xFF1E1E28),
            side: BorderSide.none,
            onPressed: f,
          ),
        );
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
      child: Row(children: [
        chip(Icons.video_library_outlined, 'All videos · ${_all.length}', () => _openAll(title: 'All videos')),
        if (pins > 0) chip(Icons.push_pin_outlined, 'Pinned · $pins', () => _openAll(title: 'Pinned', pinnedOnly: true)),
      ]),
    );
  }

  // a result card in the search results (YouTube-style full-width card)
  Widget _card(LibVideo v) {
    final frac = v.duration > 0 && v.resume > 0 ? (v.resume / v.duration).clamp(0.0, 1.0) : 0.0;
    void open() => ViceFinderFloat.openNativeFrom(context, v.id, v.resume > 5 && (v.duration <= 0 || v.resume < v.duration * 0.95) ? v.resume : 0, slot: 'lib');
    void menu() => viceMenu(context, title: v.title, items: [
          ViceMenuItem(Icons.play_arrow_rounded, v.resume > 5 ? 'Resume' : 'Play', open),
          ViceMenuItem(Icons.person_outline_rounded, 'Open creator', () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ViceCreatorPage.lib(name: v.creator, platform: '', match: (x) => x.creator.toLowerCase() == v.creator.toLowerCase())))),
        ]);
    return ViceVideoCard(
      title: v.title,
      meta: v.meta(withCreator: true),
      thumb: '$kViceFinderBase/api/video/${v.id}/thumb',
      duration: viceDur(v.duration),
      progress: frac,
      creator: v.creator,
      onTap: open,
      onLongPress: menu,
      onMore: menu,
      thumbWrap: (w) => ViceHoldPreview(vid: v.id, previewUrl: '$kViceFinderBase/api/video/${v.id}/preview', child: w),
    );
  }

  Widget _skeleton() => const SingleChildScrollView(physics: NeverScrollableScrollPhysics(), child: ViceFeedSkeleton());

  // YouTube tab: your channels like YouTube subscriptions (avatar row, then one tile per channel)
  Widget _youtube() {
    if (_loading) return _skeleton();
    final q = _q.toLowerCase();
    final chans = _creators().where((c) => c.platform.toLowerCase().contains('youtube') && (q.isEmpty || c.name.toLowerCase().contains(q))).toList()
      ..sort((a, b) => b.last.compareTo(a.last));
    if (chans.isEmpty) return const Center(child: Text('No YouTube channels yet.', style: VT.meta));
    String thumbOf(_Cr c) => c.thumb.isNotEmpty ? c.thumb : (c.libThumbs.isNotEmpty ? c.libThumbs.first : '');
    return RefreshIndicator(
      color: VC.accent,
      backgroundColor: VC.surface,
      onRefresh: () async { _loadPeople(); await _load(); },
      child: ListView(physics: const AlwaysScrollableScrollPhysics(), padding: const EdgeInsets.only(bottom: 100), children: [
        SizedBox(
          height: 104,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
            itemCount: chans.length,
            separatorBuilder: (_, __) => const SizedBox(width: 14),
            itemBuilder: (_, i) => GestureDetector(
              onTap: () => _openCreator(chans[i]),
              child: SizedBox(width: 62, child: Column(children: [
                ViceAvatar(name: chans[i].name, url: thumbOf(chans[i]), size: 56),
                const SizedBox(height: 6),
                Text(chans[i].name, maxLines: 1, overflow: TextOverflow.ellipsis, style: VT.meta.copyWith(fontSize: 11.5)),
              ])),
            ),
          ),
        ),
        const Padding(padding: EdgeInsets.fromLTRB(16, 6, 16, 4), child: Text('All channels', style: VT.section)),
        for (final c in chans)
          ViceTile(
            title: c.name,
            subtitle: [if (c.count > 0) '${c.count} videos', if (c.saved > 0) '${c.saved} saved', if (c.last > 0) viceAgo(c.last)].join(' · '),
            leading: ViceAvatar(name: c.name, url: thumbOf(c), size: 48),
            onTap: () => _openCreator(c),
          ),
      ]),
    );
  }

  // Uploads = what he sent: camera roll, files and saved links, newest saved first
  Widget _uploads() {
    if (_loading) return _skeleton();
    final l = _shown.where((x) { final g = _vgrp(x); return g == 'camera' || g == 'links'; }).toList();
    if (l.isEmpty) return Center(child: Text(_q.isEmpty ? 'Nothing uploaded yet. Tap + to add a video.' : 'No uploads match that.', style: const TextStyle(color: Colors.white54)));
    return RefreshIndicator(
      color: accent,
      backgroundColor: const Color(0xFF16161F),
      onRefresh: _load,
      child: GridView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(0, 0, 0, 100),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 1, mainAxisSpacing: 0, crossAxisSpacing: 0, mainAxisExtent: MediaQuery.of(context).size.width * 9 / 16 + 76),
        itemCount: l.length,
        itemBuilder: (_, i) => _card(l[i]),
      ),
    );
  }

  Widget _mine() {
    if (_loading) return _skeleton();
    final pend = _pending;
    final searching = _q.isNotEmpty;
    final l = searching ? _shown : const <LibVideo>[];
    final empty = _all.isEmpty && pend.isEmpty && _people.isEmpty;
    final every = _creators();
    final all = _group == null ? every : every.where((c) => _grpOf(c) == _group).toList();
    final q = _q.toLowerCase();
    final hits = searching ? all.where((c) => c.name.toLowerCase().contains(q)).toList() : const <_Cr>[];
    final most = all.where((c) => c.watch >= 60).toList()..sort((a, b) => b.watch.compareTo(a.watch));
    final top = most.take(6).toList();
    final topKeys = top.map((c) => c.key).toSet();
    final rest = all.where((c) => !topKeys.contains(c.key)).toList()..sort((a, b) => b.last.compareTo(a.last));   // newest first
    if (_group != null && _gsort == 'oldest') rest.sort((a, b) => a.last.compareTo(b.last));
    if (_group != null && _gsort == 'random') rest.shuffle(math.Random(_gseed));
    if (_group != null && _gsort == 'popular') rest.sort((a, b) => (b.watch + (b.count > b.saved ? b.count : b.saved) * 60).compareTo(a.watch + (a.count > a.saved ? a.count : a.saved) * 60));
    return Column(children: [
      Expanded(
        child: RefreshIndicator(
          color: accent,
          backgroundColor: const Color(0xFF16161F),
          onRefresh: () async {
            _loadPeople();
            _loadFavs();
            await _load();
          },
          child: empty
              ? ListView(children: [Padding(padding: const EdgeInsets.all(40), child: Center(child: Text(_err ?? 'No videos yet. Tap + to add one.', textAlign: TextAlign.center, style: const TextStyle(color: Colors.white54))))])
              : CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    if (!searching && _group == null) ...[
                      SliverToBoxAdapter(child: _quickChips()),
                      SliverToBoxAdapter(child: _watchedRow()),
                      SliverToBoxAdapter(child: _groupTiles(every)),
                      const SliverToBoxAdapter(child: SizedBox(height: 100)),
                    ] else if (!searching) ...[
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(10, 8, 10, 0),
                          child: Row(children: [
                            IconButton(onPressed: () => setState(() => _group = null), icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20, color: Colors.white)),
                            Text(_groupDefs.firstWhere((g) => g.$1 == _group).$2, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 19)),
                          ]),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: 46,
                          child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 14), children: [
                            for (final (k, l) in const [('recent', 'Recent'), ('oldest', 'Oldest'), ('random', 'Random'), ('popular', 'Popular')])
                              Padding(
                                padding: const EdgeInsets.only(right: 8, top: 4, bottom: 4),
                                child: ChoiceChip(
                                  label: Text(l, style: TextStyle(fontWeight: FontWeight.w700, color: _gsort == k ? Colors.white : Colors.white70)),
                                  selected: _gsort == k,
                                  selectedColor: accent,
                                  backgroundColor: const Color(0xFF1E1E28),
                                  side: BorderSide.none,
                                  showCheckmark: false,
                                  onSelected: (_) {
                                    HapticFeedback.selectionClick();
                                    setState(() {
                                      if (k == 'random') _gseed = DateTime.now().millisecondsSinceEpoch;   // tap Random again = a new shuffle
                                      _gsort = k;
                                    });
                                  },
                                ),
                              ),
                          ]),
                        ),
                      ),
                      if (top.isNotEmpty) ...[
                        SliverToBoxAdapter(child: _heading('Creators you watch most', sub: 'by time watched')),
                        _creatorGrid(top, showWatch: true),
                      ],
                      SliverToBoxAdapter(child: _heading(top.isEmpty ? 'Creators' : 'More creators', sub: _group == null || _gsort == 'recent' ? 'newest first' : _gsort == 'oldest' ? 'oldest first' : _gsort == 'popular' ? 'most watched and most videos' : 'shuffled')),
                      if (rest.isEmpty && _people.isEmpty)
                        const SliverToBoxAdapter(child: Padding(padding: EdgeInsets.all(30), child: Center(child: SizedBox(width: 26, height: 26, child: CircularProgressIndicator(strokeWidth: 2.6, color: accent)))))
                      else
                        _creatorGrid(rest),
                      const SliverToBoxAdapter(child: SizedBox(height: 100)),
                    ] else ...[
                      if (hits.isNotEmpty) ...[
                        SliverToBoxAdapter(child: _heading('Creators')),
                        _creatorGrid(hits),
                      ],
                      SliverToBoxAdapter(child: _heading('Saved videos')),
                      if (l.isEmpty)
                        const SliverToBoxAdapter(child: Padding(padding: EdgeInsets.all(30), child: Center(child: Text('No saved videos match that. Swipe to Recordings to search those.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white54)))))
                      else
                        SliverPadding(
                          padding: const EdgeInsets.fromLTRB(0, 0, 0, 100),
                          sliver: SliverGrid(
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 1, mainAxisSpacing: 0, crossAxisSpacing: 0, mainAxisExtent: MediaQuery.of(context).size.width * 9 / 16 + 76),
                            delegate: SliverChildBuilderDelegate((_, i) => _card(l[i]), childCount: l.length),
                          ),
                        ),
                    ],
                  ],
                ),
        ),
      ),
    ]);
  }

  Widget _chipRow() => ViceChipRow(
        labels: [for (final p in _pages) p.$2],
        selected: _tabs.index,
        onSelected: (i) {
          HapticFeedback.selectionClick();
          _tabs.index = i;
        },
      );

  // One strip of progress bars at the top of every Videos tab: uploads, links being fetched, and translations. Nothing runs without a bar.
  Widget _progressDock() {
    final pend = _pending;
    final tj = ViceLists.i.jobs;
    return Column(children: [
      if (_upMsg != null)
        Container(
          margin: const EdgeInsets.fromLTRB(14, 4, 14, 4),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: _upErr ? const Color(0xFF30303A) : const Color(0xFF16161F), borderRadius: BorderRadius.circular(12)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: Text(_upMsg!, style: const TextStyle(color: Colors.white, fontSize: 13))),
              if (_upErr || (_upFrac ?? 0) >= 1) GestureDetector(behavior: HitTestBehavior.opaque, onTap: () => setState(() => _upMsg = null), child: const Padding(padding: EdgeInsets.all(12), child: Icon(Icons.close, size: 18, color: Colors.white54))),
            ]),
            if (!_upErr && (_upFrac ?? 0) < 1) Padding(padding: const EdgeInsets.only(top: 6), child: LinearProgressIndicator(value: _upFrac, minHeight: 3, color: accent, backgroundColor: const Color(0x33FFFFFF))),
          ]),
        ),
      for (final e in pend) _pendingRow(e),
      for (final t in tj) _dubRow(t),
    ]);
  }

  Widget _dubRow(Map<String, dynamic> t) {
    final pct = ((t['pct'] ?? 0) as num).toDouble();
    final working = t['state'] == 'working';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: const Color(0xFF16161F), borderRadius: BorderRadius.circular(12)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(working ? 'Translating... ${pct.round()}%' : 'Translating: waiting in the queue', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          LinearProgressIndicator(value: working && pct > 0 ? pct / 100 : null, minHeight: 3, color: accent, backgroundColor: const Color(0x33FFFFFF)),
          const SizedBox(height: 4),
          Text('${t['title'] ?? ''}  ·  ${t['stage'] ?? ''}', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white54, fontSize: 12)),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pad = MediaQuery.of(context).padding;
    return ViceBackGuard(child: Scaffold(
      backgroundColor: bg,
      body: Column(children: [
        Padding(
          padding: EdgeInsets.fromLTRB(14, pad.top + 6, 52, 6),
          child: Row(children: [
            const ViceLogo(size: 28, animate: false),
            const SizedBox(width: 12),
            if (_tabs.index == 1) const Expanded(child: Text('Finds', style: VT.heading)) else Expanded(
              child: Container(
                height: 40,
                decoration: BoxDecoration(color: VC.surface2, borderRadius: BorderRadius.circular(20)),
                child: TextField(
                  controller: _search,
                  focusNode: _focus,
                  textInputAction: TextInputAction.search,
                  onSubmitted: _remember,
                  onChanged: (v) => setState(() => _q = v.trim()),
                  style: const TextStyle(color: VC.text),
                  decoration: const InputDecoration(border: InputBorder.none, hintText: 'Search videos', hintStyle: TextStyle(color: VC.faint), prefixIcon: Icon(Icons.search, color: VC.dim, size: 20), contentPadding: EdgeInsets.symmetric(vertical: 10)),
                ),
              ),
            ),
          ]),
        ),
        _recentSearches(),
        _chipRow(),
        _progressDock(),
        Expanded(
          child: TabBarView(controller: _tabs, children: [
            _mine(),
            const SafeArea(top: false, child: SavedSearchPage(embedded: true)),
            ViceSrPage(key: const ValueKey('sr-search'), embedded: true, query: _q, initialView: 'recent'),
            _youtube(),
          ]),
        ),
      ]),
    ));
  }
}

class _Cr {
  _Cr({required this.name, required this.key, required this.platform, required this.thumb, required this.count, required this.saved, required this.last, required this.watch, required this.sr, required this.fav, required this.libThumbs});
  final String name, key, platform, thumb;
  final int count, saved;
  final double last, watch;
  final bool sr, fav;
  final List<String> libThumbs;
}

/// One card per creator: a collage of their newest pictures (big one left, two small on the right), name, star, and one line of facts.
class _CreatorCard extends StatefulWidget {
  const _CreatorCard({super.key, required this.c, required this.fav, required this.subtitle, required this.onTap, this.onFav});
  final _Cr c;
  final bool fav;
  final String subtitle;
  final VoidCallback onTap;
  final VoidCallback? onFav;
  @override
  State<_CreatorCard> createState() => _CreatorCardState();
}

class _CreatorCardState extends State<_CreatorCard> {
  static final Map<String, List<String>> _cache = {};   // creator -> pictures of their newest recordings
  static int _busy = 0;
  List<String> _srThumbs = const [];

  @override
  void initState() {
    super.initState();
    if (widget.c.sr) {
      final hit = _cache[widget.c.key];
      if (hit != null) {
        _srThumbs = hit;
      } else {
        _fetch();
      }
    }
  }

  Future<void> _fetch() async {
    // at most three at a time, so a long creator list never floods the server
    while (_busy >= 3) {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      if (!mounted) return;
    }
    _busy++;
    try {
      final r = jsonDecode((await http.get(Uri.parse('$kViceFinderBase/api/sr/list').replace(queryParameters: {'view': 'streamer', 'who': widget.c.name, 'q': '', 'tags': '', 'offset': '0', 'limit': '3'})).timeout(const Duration(seconds: 40))).body) as Map<String, dynamic>;
      final t = [for (final e in (r['items'] as List)) '${(e as Map)['thumb'] ?? ''}'].where((e) => e.isNotEmpty).toList();
      _cache[widget.c.key] = t;
      if (mounted) setState(() => _srThumbs = t);
    } catch (_) {
      // keep the single picture we already have
    } finally {
      _busy--;
    }
  }

  Widget _tile(String url, {int strip = 1}) {
    if (viceIsStrip(url)) return ViceStripFrame(url, index: strip);
    return Image.network(url, fit: BoxFit.cover, cacheWidth: 360, gaplessPlayback: true, errorBuilder: (_, __, ___) => const ColoredBox(color: Color(0xFF1B1B26)));
  }

  Widget _collage() {
    final c = widget.c;
    // newest first: the creator's newest recordings, then saved videos; a lone strip picture is split into its three frames
    final tiles = <Widget>[];
    final urls = [..._srThumbs, ...c.libThumbs];
    if (urls.isEmpty && c.thumb.isNotEmpty) urls.add(c.thumb);
    if (urls.length == 1 && viceIsStrip(urls.first)) {
      tiles..add(_tile(urls.first, strip: 1))..add(_tile(urls.first, strip: 0))..add(_tile(urls.first, strip: 2));
    } else {
      for (final u in urls.take(3)) {
        tiles.add(_tile(u));
      }
    }
    const gap = SizedBox(width: 2, height: 2);
    if (tiles.isEmpty) return const ColoredBox(color: Color(0xFF1B1B26), child: Center(child: Icon(Icons.movie_outlined, color: Color(0xFF3A3E52))));
    if (tiles.length == 1) return tiles[0];
    if (tiles.length == 2) return Row(children: [Expanded(child: tiles[0]), gap, Expanded(child: tiles[1])]);
    return Row(children: [
      Expanded(flex: 2, child: tiles[0]),
      gap,
      Expanded(child: Column(children: [Expanded(child: tiles[1]), gap, Expanded(child: tiles[2])])),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.c;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onTap,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(fit: StackFit.expand, children: [
              _collage(),
              const DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, stops: [0.65, 1], colors: [Color(0x00000000), Color(0x99000000)]))),
              if (c.platform.isNotEmpty)
                Positioned(left: 8, top: 8, child: Container(padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3), decoration: BoxDecoration(color: const Color(0xB0000000), borderRadius: BorderRadius.circular(9)), child: Text(c.platform, style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w800)))),
            ]),
          ),
        ),
        const SizedBox(height: 7),
        Row(children: [
          Expanded(child: Text(c.key == 'unknown' ? 'Unsorted' : c.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14))),
          if (widget.onFav != null)
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: widget.onFav,
              child: SizedBox(width: 44, height: 28, child: Icon(widget.fav ? Icons.star_rounded : Icons.star_outline_rounded, size: 20, color: widget.fav ? const Color(0xFFF1F1F4) : const Color(0xFF6B6F85))),
            ),
        ]),
        Text(widget.subtitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFF8A8FA3), fontSize: 11.5)),
      ]),
    );
  }
}
