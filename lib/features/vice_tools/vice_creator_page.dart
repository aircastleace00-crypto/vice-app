import 'dart:async';
import 'dart:math' as math;
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

import 'vice_card_preview.dart';
import 'vice_finder_float.dart';
import 'vice_lists.dart';
import 'vice_native_player.dart';
import 'vice_style.dart';

// ---------------------------------------------------------------- shared helpers (Library + creator pages)

const _mon = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

/// "Nov 28" (this year) or "Nov 28, 2025".
String viceDate(double epoch) {
  final d = DateTime.fromMillisecondsSinceEpoch((epoch * 1000).round());
  return '${_mon[d.month - 1]} ${d.day}${d.year == DateTime.now().year ? '' : ', ${d.year}'}';
}

String viceTime(double epoch) {
  final d = DateTime.fromMillisecondsSinceEpoch((epoch * 1000).round());
  final h = d.hour % 12 == 0 ? 12 : d.hour % 12;
  return '$h:${d.minute.toString().padLeft(2, '0')} ${d.hour >= 12 ? 'PM' : 'AM'}';
}

/// "just now" / "5 min ago" / "3 hours ago" / "2 days ago" (under 7 days), else the date.
String viceAgo(double t) {
  if (t <= 0) return '';
  final s = DateTime.now().millisecondsSinceEpoch / 1000 - t;
  if (s < 60) return 'just now';
  if (s < 3600) return '${(s / 60).floor()} min ago';
  if (s < 86400) {
    final h = (s / 3600).floor();
    return h == 1 ? '1 hour ago' : '$h hours ago';
  }
  final d = (s / 86400).floor();
  if (d < 7) return d == 1 ? '1 day ago' : '$d days ago';
  return viceDate(t);
}

String viceDur(double s) {
  final t = s.round();
  final h = t ~/ 3600, m = (t % 3600) ~/ 60, x = t % 60;
  return h > 0 ? '$h:${m.toString().padLeft(2, '0')}:${x.toString().padLeft(2, '0')}' : '$m:${x.toString().padLeft(2, '0')}';
}

String viceCount(int n) => n >= 1000000 ? '${(n / 1e6).toStringAsFixed(1)}M' : n >= 1000 ? '${(n / 1000).toStringAsFixed(n >= 10000 ? 0 : 1)}K' : '$n';

/// The server sends UTC times without a zone mark ("2026-11-28T02:33:04"). -> epoch seconds, or null.
double? viceParseUtc(String iso) {
  if (iso.isEmpty) return null;
  final hasZone = iso.endsWith('Z') || RegExp(r'[+-]\d\d:?\d\d$').hasMatch(iso);
  final d = DateTime.tryParse(hasZone ? iso : '${iso}Z');
  return d == null ? null : d.millisecondsSinceEpoch / 1000;
}

/// The creator's own page on the site the video came from (null when we cannot tell).
String? viceProfileUrl(String name, String platform) {
  final n = name.replaceFirst('@', '').trim();
  if (n.isEmpty || n == 'Unknown' || n.contains(' ')) return null;
  final p = platform.toLowerCase();
  if (p.contains('tiktok')) return 'https://www.tiktok.com/@$n';
  if (p.contains('twitch')) return 'https://www.twitch.tv/$n';
  if (p.contains('kick')) return 'https://kick.com/$n';
  if (p.contains('youtube')) return 'https://www.youtube.com/@$n';
  if (p == 'x' || p.contains('twitter') || p.contains('x (')) return 'https://x.com/$n';
  return null;
}

String viceProfileLabel(String platform) {
  final p = platform.toLowerCase();
  if (p.contains('tiktok')) return 'TikTok';
  if (p.contains('twitch')) return 'Twitch';
  if (p.contains('kick')) return 'Kick';
  if (p.contains('youtube')) return 'YouTube';
  if (p == 'x' || p.contains('twitter') || p.contains('x (')) return 'X';
  return platform;
}

/// Phone-app addresses to try before the web page: TikTok and X open their own apps when installed.
List<Uri> viceNativeCandidates(Uri u) {
  final h = u.host.toLowerCase().replaceFirst(RegExp(r'^(www|mobile|m)\.'), '');
  final out = <Uri>[];
  if (h == 'x.com' || h == 'twitter.com') {
    final seg = u.pathSegments.where((e) => e.isNotEmpty).toList();
    final si = seg.indexOf('status');
    if (si >= 0 && si + 1 < seg.length) {
      out.add(Uri.parse('twitter://status?id=${seg[si + 1]}'));
    } else if (seg.isNotEmpty && !['i', 'home', 'search', 'explore', 'intent'].contains(seg.first)) {
      out.add(Uri.parse('twitter://user?screen_name=${seg.first}'));
    }
  } else if (h == 'tiktok.com' || h.endsWith('.tiktok.com')) {
    final seg = u.pathSegments.where((e) => e.isNotEmpty).toList();
    if (seg.isNotEmpty && seg.first.startsWith('@') && seg.length == 1) {
      out.add(Uri.parse('snssdk1233://user/profile/${seg.first.substring(1)}'));
    }
  }
  return out;
}

bool viceIsSocialLink(Uri u) {
  final h = u.host.toLowerCase().replaceFirst(RegExp(r'^(www|mobile|m)\.'), '');
  return h == 'x.com' || h == 'twitter.com' || h == 'tiktok.com' || h.endsWith('.tiktok.com');
}

/// Opens a link. TikTok and X links go to their own apps first (universal link without the browser, then the app's own scheme),
/// and only fall back to the browser when the app is not installed. Everything else opens as before.
Future<void> viceOpenUrl(BuildContext context, String url) async {
  final u = Uri.tryParse(url);
  var ok = false;
  if (u != null && viceIsSocialLink(u)) {
    try {
      ok = await launchUrl(u, mode: LaunchMode.externalNonBrowserApplication);
    } catch (_) {
      ok = false;
    }
    if (!ok) {
      for (final c in viceNativeCandidates(u)) {
        try {
          ok = await launchUrl(c, mode: LaunchMode.externalApplication);
        } catch (_) {
          ok = false;
        }
        if (ok) break;
      }
    }
  }
  if (!ok) {
    try {
      ok = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (_) {
      ok = false;
    }
  }
  if (!ok && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Could not open that page.'), behavior: SnackBarBehavior.floating));
  }
}

/// Opens the page a video came from (the saved link, or its StreamRecorder page).
Future<void> viceOpenOrigin(BuildContext context, {String? vid, String? rid, String? source}) async {
  if (source != null && source.startsWith('http')) return viceOpenUrl(context, source);
  final msg = ScaffoldMessenger.of(context);
  try {
    final r = await http.get(Uri.parse('$kViceFinderBase/api/where?${vid != null ? 'vid=${Uri.encodeQueryComponent(vid)}' : 'rid=${Uri.encodeQueryComponent(rid ?? '')}'}')).timeout(const Duration(seconds: 40));
    final u = (jsonDecode(r.body) as Map)['url'] as String?;
    if (u == null) throw 'no page';
    if (context.mounted) await viceOpenUrl(context, u);
  } catch (_) {
    msg.showSnackBar(const SnackBar(content: Text('No original page is saved for this one.'), behavior: SnackBarBehavior.floating));
  }
}

/// Wraps a page so that a swipe in from the screen edge (or Back) while a video is open at full size shrinks the video
/// to the corner instead of leaving the page (it used to throw you all the way out of Tools).
/// "International Wanker Pack 12 - x" and "... 13 - y" share a series key; used to fold long runs of the same thing into one tile.
String viceSeriesKey(String t) {
  final w = t.toLowerCase().replaceAll(RegExp(r'[^a-z\s]'), ' ').split(RegExp(r'\s+')).where((e) => e.length > 1).take(3).toList();
  final k = w.join(' ');
  return k.length >= 7 ? k : '';
}

/// One back step = one level. While the player is open (and for a moment after it shrinks) a back swipe only closes the player,
/// it never also leaves the page under it (that double step was what dropped you on Tools).
final ValueNotifier<bool> viceNavSettling = ValueNotifier(false);
bool _viceNavHooked = false;
void _viceNavHook() {
  if (_viceNavHooked) return;
  _viceNavHooked = true;
  var prev = ViceNativePlayer.fullOpen.value;
  ViceNativePlayer.fullOpen.addListener(() {
    final now = ViceNativePlayer.fullOpen.value;
    if (prev && !now) {
      viceNavSettling.value = true;
      Timer(const Duration(milliseconds: 800), () => viceNavSettling.value = false);
    }
    prev = now;
  });
}

class ViceBackGuard extends StatelessWidget {
  const ViceBackGuard({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    _viceNavHook();
    return AnimatedBuilder(
      animation: Listenable.merge([ViceNativePlayer.fullOpen, viceNavSettling]),
      child: child,
      builder: (_, c) {
        final full = ViceNativePlayer.fullOpen.value;
        return PopScope(
          canPop: !full && !viceNavSettling.value,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop && full) ViceNativePlayer.minimizeCurrent();
          },
          child: c!,
        );
      },
    );
  }
}

// ---------------------------------------------------------------- the library video model

class LibVideo {
  LibVideo(Map<String, dynamic> j)
      : id = '${j['id']}',
        rawTitle = '${j['title'] ?? ''}',
        rawCreator = '${j['creator'] ?? ''}',
        site = '${j['site'] ?? ''}',
        duration = ((j['duration'] ?? 0) as num).toDouble(),
        size = ((j['size'] ?? 0) as num).toInt(),
        resume = ((j['resume'] ?? 0) as num).toDouble(),
        added = ((j['added'] ?? 0) as num).toDouble(),
        posted = (j['posted'] as num?)?.toDouble(),
        watched = (j['watched'] as num?)?.toDouble(),
        likes = (j['likes'] as num?)?.toInt(),
        origin = '${j['origin'] ?? ''}',
        source = '${j['source'] ?? ''}',
        pinCount = ((j['pin_count'] ?? 0) as num).toInt();
  final String id, rawTitle, rawCreator, site, origin, source;
  final double duration, resume, added;
  final double? posted, watched;
  final int size, pinCount;
  final int? likes;

  /// who it is by: the saved creator, or (for files with no creator) the name the file starts with
  late final String creator = _creator();
  late final String title = _title();

  // file names from the photo picker start with "image picker <long id> "; web titles carry HTML codes
  late final String _clean = rawTitle
      .replaceFirst(RegExp(r'^image picker \S+ '), '')
      .replaceAll('&#039;', "'")
      .replaceAll('&amp;', '&')
      .replaceAll('&quot;', '"')
      .trim();

  /// when it went up (posted) if known, otherwise when you saved it
  double get when => posted ?? added;

  String _creator() {
    final c = rawCreator.trim();
    if (c.isNotEmpty && c != 'Unknown') return c;
    final t = _clean;
    var m = RegExp(r'^tiktok[ _]+(.+?)[ _]+20\d\d', caseSensitive: false).firstMatch(t);
    if (m != null) return m[1]!.replaceAll('_', ' ');
    m = RegExp(r'^(\S+) \d{6,}').firstMatch(t);
    if (m != null) return m[1]!;
    m = RegExp(r'^(\S+?) - .*\(post \d+\)$').firstMatch(t);
    if (m != null) return m[1]!;
    m = RegExp(r'^(.+?) · ').firstMatch(t);
    if (m != null && m[1]!.length < 30) return m[1]!;
    return 'Unknown';
  }

  // a title that is only an id / file name ("v14044g50000d68piv7og6 5ofk2lpnug", "xchuyito 177330531 359532714 720p")
  bool _junk(String t) {
    final s = t.trim();
    if (s.isEmpty) return true;
    if (RegExp(r'ScreenRecording_|SaveClip\.App|StorySaver|[0-9a-f]{24,}|[A-Za-z0-9_-]{30,}', caseSensitive: false).hasMatch(s)) return true;
    if (RegExp(r'^tiktok[ _]+\S+[ _]+20\d\d', caseSensitive: false).hasMatch(s)) return true;
    final tok = s.split(RegExp(r'\s+'));
    bool digitTok(String x) => RegExp(r'\d').hasMatch(x) && !RegExp(r'^[A-Za-z]+$').hasMatch(x) && !x.contains('.') ;
    if (tok.length == 1) return s.length >= 14 && RegExp(r'\d').hasMatch(s) && !s.contains(' ');
    final rest = tok.skip(1).toList();
    return rest.every((x) => digitTok(x) || RegExp(r'^\d+p$').hasMatch(x)) && (digitTok(tok.first) || !RegExp(r'\d').hasMatch(tok.first));
  }

  String _title() {
    if (!_junk(_clean)) return _clean.replaceFirst(RegExp(r'^\S+ - (?=.*\(post \d+\)$)'), '').replaceFirst(RegExp(r' \(post \d+\)$'), '');
    final who = creator != 'Unknown' ? creator : (site.isNotEmpty && site != 'Other' ? site : 'Video');
    final w = when;
    return w > 0 ? '$who · ${viceDate(w)} · ${viceTime(w)}' : who;
  }

  /// one line under the title: Posted ... · Saved ... · likes
  String meta({bool withCreator = false}) => [
        if (withCreator && creator != 'Unknown') creator,
        if (posted != null) 'Posted ${viceDate(posted!)}',
        'Saved ${viceAgo(added)}',
        if (likes != null && likes! > 0) '♥ ${viceCount(likes!)}',
      ].where((e) => e.isNotEmpty && e != 'Saved ').join(' · ');

  static Future<List<LibVideo>> fetchAll({bool withQueue = false}) async {
    final r = jsonDecode((await http.get(Uri.parse('$kViceFinderBase/api/videos')).timeout(const Duration(seconds: 30))).body) as Map<String, dynamic>;
    return (r['videos'] as List).map((e) => LibVideo(e as Map<String, dynamic>)).where((e) => withQueue || e.origin != 'queue').toList();
  }
}

// ---------------------------------------------------------------- StreamRecorder / YouTube catalog item

class _SrRow {
  _SrRow(Map<String, dynamic> j)
      : id = '${j['id']}',
        ytid = j['ytid'] as String?,
        url = j['url'] as String?,
        title = '${j['title'] ?? ''}',
        platform = '${j['platform'] ?? ''}',
        when = viceParseUtc('${j['at'] ?? ''}'),
        duration = ((j['duration'] ?? 0) as num).toDouble(),
        thumb = '${j['thumb'] ?? ''}',
        vid = j['vid'] as String?,
        resume = ((j['resume'] ?? 0) as num).toDouble(),
        daysLeft = (j['days_left'] as num?)?.toDouble(),
        views = (j['views'] as num?)?.toInt() ?? 0;
  final int views;
  final String id, title, platform, thumb;
  final String? ytid, vid, url;
  final double? when, daysLeft;
  final double duration, resume;
}

// ---------------------------------------------------------------- the creator page (YouTube-style channel page)

class ViceCreatorPage extends StatefulWidget {
  /// A creator in your Library: [match] picks which saved videos belong to this page.
  const ViceCreatorPage.lib({super.key, required this.name, this.platform = '', this.thumb, required this.match, this.initialSort = 'latest'})
      : sr = false,
        who = null;

  /// A StreamRecorder / YouTube-catalog creator: their recordings come from the StreamRecorder list.
  const ViceCreatorPage.sr({super.key, required this.name, this.platform = '', this.thumb, this.initialSort = 'latest', this.who})
      : sr = true,
        match = null;

  final String name, platform;
  final String? thumb, who;     // who: query name when it differs from the title (e.g. platform:thisvid = a whole source as one list)
  final bool sr;
  final bool Function(LibVideo)? match;
  final String initialSort;

  @override
  State<ViceCreatorPage> createState() => _ViceCreatorPageState();
}

class _Pinned extends SliverPersistentHeaderDelegate {
  _Pinned(this.child, this.h);
  final Widget child;
  final double h;
  @override
  double get minExtent => h;
  @override
  double get maxExtent => h;
  @override
  Widget build(BuildContext c, double o, bool overlaps) => child;
  @override
  bool shouldRebuild(covariant _Pinned old) => true;
}

class _ViceCreatorPageState extends State<ViceCreatorPage> {
  static const bg = Color(0xFF141418);
  static const accent = VC.accent;
  static const grey = VC.dim;

  late String _sort = widget.initialSort;
  int _seed = DateTime.now().millisecondsSinceEpoch;
  List<LibVideo> _lib = [];
  final List<_SrRow> _srItems = [];
  Map<String, int> _pins = {};   // video id -> number of pins (so StreamRecorder items you pinned show under Pinned)
  int _srTotal = 0;
  bool _loading = true, _loadingAll = false;
  String? _err;
  Timer? _poll;

  @override
  void initState() {
    super.initState();
    _load();
    if (!widget.sr) _poll = Timer.periodic(const Duration(seconds: 6), (_) => _load(quiet: true));
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  String get _slot => widget.sr ? 'sr' : 'lib';

  Future<void> _load({bool quiet = false}) async {
    try {
      if (widget.sr) {
        // pins live on the library copy of a recording (id "sr<rid>"), so fetch those first
        try {
          final all = await LibVideo.fetchAll(withQueue: true);
          _pins = {for (final v in all) if (v.pinCount > 0) v.id: v.pinCount};
        } catch (_) {}
        await _loadSr();
      } else {
        final all = await LibVideo.fetchAll();
        final l = all.where(widget.match!).toList();
        if (!mounted) return;
        setState(() {
          _lib = l;
          _err = null;
          _loading = false;
        });
      }
    } catch (_) {
      if (!mounted || quiet) return;
      setState(() {
        _err = 'Could not load this page. Pull down to try again.';
        _loading = false;
      });
    }
  }

  Future<void> _loadSr() async {
    Uri u(int off) => Uri.parse('$kViceFinderBase/api/sr/list').replace(queryParameters: {'view': 'streamer', 'who': widget.who ?? widget.name, 'q': '', 'tags': '', 'offset': '$off', 'limit': '60'});
    final first = jsonDecode((await http.get(u(0)).timeout(const Duration(seconds: 120))).body) as Map<String, dynamic>;
    if (!mounted) return;
    final items = (first['items'] as List).map((e) => _SrRow(e as Map<String, dynamic>)).toList();
    setState(() {
      _srItems
        ..clear()
        ..addAll(items);
      _srTotal = (first['total'] as num).toInt();
      _loading = false;
      _err = null;
      _loadingAll = _srItems.length < _srTotal;
    });
    // the rest arrives page by page in the background (needed for "Earliest")
    while (mounted && _srItems.length < _srTotal && _srItems.length < 2000) {
      try {
        final r = jsonDecode((await http.get(u(_srItems.length)).timeout(const Duration(seconds: 60))).body) as Map<String, dynamic>;
        final more = (r['items'] as List).map((e) => _SrRow(e as Map<String, dynamic>)).toList();
        if (more.isEmpty) break;
        if (!mounted) return;
        setState(() => _srItems.addAll(more));
      } catch (_) {
        break;
      }
    }
    if (mounted) setState(() => _loadingAll = false);
  }

  // ---- sorting
  List<LibVideo> get _libSorted {
    final l = List<LibVideo>.of(_lib);
    switch (_sort) {
      case 'earliest':
        l.sort((a, b) => a.when.compareTo(b.when));
      case 'random':
        l.shuffle(math.Random(_seed));
      case 'popular':
        // likes (from X posts) when we have them, then videos you pinned, then ones you came back to
        int sc(LibVideo v) => (v.likes ?? 0) * 1000 + v.pinCount * 100 + (v.resume > 5 ? 10 : 0);
        l.sort((a, b) => sc(b) != sc(a) ? sc(b).compareTo(sc(a)) : b.when.compareTo(a.when));
      case 'recommended':
        final now = DateTime.now().millisecondsSinceEpoch / 1000.0;
        double sc(LibVideo v) {
          final ageDays = math.max(0.0, (now - v.when) / 86400);
          return v.pinCount * 100.0 + (v.resume > 5 ? 30 : 0) + math.log(1 + (v.likes ?? 0)) / math.ln10 * 20 + (v.watched == null ? 15 : 0) + 20 * math.exp(-ageDays / 60);
        }
        l.sort((a, b) => sc(b) != sc(a) ? sc(b).compareTo(sc(a)) : b.when.compareTo(a.when));
      case 'pinned':
        l.removeWhere((v) => v.pinCount == 0);
        l.sort((a, b) => b.pinCount != a.pinCount ? b.pinCount.compareTo(a.pinCount) : b.when.compareTo(a.when));
      default:
        l.sort((a, b) => b.when.compareTo(a.when));
    }
    return l;
  }

  final Set<String> _openGroups = {};

  Widget _groupHeader(String key, int n, String thumb, bool open) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.selectionClick();
          setState(() => open ? _openGroups.remove(key) : _openGroups.add(key));
        },
        child: Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: const Color(0xFF1B1B22), borderRadius: BorderRadius.circular(14)),
          child: Row(children: [
            ClipRRect(borderRadius: BorderRadius.circular(8), child: SizedBox(width: 112, height: 63, child: Image.network(thumb, fit: BoxFit.cover, cacheWidth: 300, gaplessPlayback: true, errorBuilder: (_, __, ___) => const ColoredBox(color: Color(0xFF24242C))))),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(key.split(' ').map((w) => w.isEmpty ? w : w[0].toUpperCase() + w.substring(1)).join(' '), maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15)),
                const SizedBox(height: 3),
                Text('$n videos', style: const TextStyle(color: Color(0xFF8E8E9A), fontSize: 12.5)),
              ]),
            ),
            AnimatedRotation(turns: open ? 0.5 : 0, duration: const Duration(milliseconds: 180), child: const Icon(Icons.expand_more_rounded, color: Colors.white70)),
            const SizedBox(width: 4),
          ]),
        ),
      );

  /// the list as widgets; any series with more than 3 videos becomes one tile that opens on tap
  List<Widget> _rows(List<LibVideo> lib, List<_SrRow> sr) {
    final isSr = widget.sr;
    final n = isSr ? sr.length : lib.length;
    String keyAt(int i) => viceSeriesKey(isSr ? sr[i].title : lib[i].rawTitle);
    final counts = <String, int>{};
    for (var i = 0; i < n; i++) {
      final k = keyAt(i);
      if (k.isNotEmpty) counts[k] = (counts[k] ?? 0) + 1;
    }
    final out = <Widget>[];
    final seen = <String>{};
    for (var i = 0; i < n; i++) {
      final k = keyAt(i);
      final big = k.isNotEmpty && counts[k]! > 3;
      if (big && seen.add(k)) out.add(_groupHeader(k, counts[k]!, isSr ? sr[i].thumb : '$kViceFinderBase/api/video/${lib[i].id}/thumb', _openGroups.contains(k)));
      if (!big || _openGroups.contains(k)) out.add(isSr ? _srCard(sr[i]) : _libCard(lib[i]));
    }
    return out;
  }

  int _srPins(_SrRow r) => _pins[r.vid ?? ''] ?? _pins['sr${r.id}'] ?? _pins[r.id] ?? 0;

  List<_SrRow> get _srSorted {
    final l = List<_SrRow>.of(_srItems);
    switch (_sort) {
      case 'earliest':
        l.sort((a, b) => (a.when ?? 0).compareTo(b.when ?? 0));
      case 'random':
        l.shuffle(math.Random(_seed));
      case 'longest':
        l.sort((a, b) => b.duration.compareTo(a.duration));
      case 'recommended':
        final now = DateTime.now().millisecondsSinceEpoch / 1000.0;
        double sc(_SrRow r) {
          final ageDays = math.max(0.0, (now - (r.when ?? now)) / 86400);
          return _srPins(r) * 100.0 + (r.resume > 5 ? 30 : 0) + math.log(1 + r.views) / math.ln10 * 25 + 20 * math.exp(-ageDays / 90);
        }
        l.sort((a, b) => sc(b) != sc(a) ? sc(b).compareTo(sc(a)) : (b.when ?? 0).compareTo(a.when ?? 0));
      case 'popular':
        l.sort((a, b) => a.views != b.views ? b.views.compareTo(a.views) : (b.when ?? 0).compareTo(a.when ?? 0));
      case 'pinned':
        l.removeWhere((r) => _srPins(r) == 0);
        l.sort((a, b) => (b.when ?? 0).compareTo(a.when ?? 0));
      default:
        l.sort((a, b) => (b.when ?? 0).compareTo(a.when ?? 0));
    }
    return l;
  }

  // ---- play
  String? _opening;
  Future<void> _playSr(_SrRow it) async {
    if (_opening != null) return;
    HapticFeedback.lightImpact();
    setState(() => _opening = it.id);
    try {
      final r = jsonDecode((await http.post(Uri.parse('$kViceFinderBase/api/sr/open'), headers: {'Content-Type': 'application/json'}, body: jsonEncode({'rid': it.id, 'from': it.resume})).timeout(const Duration(seconds: 30))).body) as Map<String, dynamic>;
      final vid = r['id'] as String?;
      if (vid == null) throw Exception(r['error'] ?? 'no id');
      if (mounted) ViceFinderFloat.openNativeFrom(context, vid, 0, slot: _slot);
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Could not open that recording: $e'), behavior: SnackBarBehavior.floating));
    }
    if (mounted) setState(() => _opening = null);
  }

  // ---- header
  String get _platformShown {
    if (widget.platform.isNotEmpty) return widget.platform;
    if (!widget.sr && _lib.isNotEmpty) {
      final c = <String, int>{};
      for (final v in _lib) {
        if (v.site.isNotEmpty) c[v.site] = (c[v.site] ?? 0) + 1;
      }
      if (c.isNotEmpty) return (c.entries.toList()..sort((a, b) => b.value.compareTo(a.value))).first.key;
    }
    return '';
  }

  Widget _avatar(double size) {
    final String? t = widget.thumb ?? (_lib.isNotEmpty ? '$kViceFinderBase/api/video/${(List.of(_lib)..sort((a, b) => b.added.compareTo(a.added))).first.id}/thumb' : null);
    return ClipOval(
      child: SizedBox(
        width: size,
        height: size,
        child: t == null
            ? const ColoredBox(color: Color(0xFF1B1B25), child: Icon(Icons.person, color: Colors.white38))
            : t.contains('/api/video/')
                ? Image.network(t, fit: BoxFit.cover, cacheWidth: 300, errorBuilder: (_, __, ___) => const ColoredBox(color: Color(0xFF1B1B25)))
                : ViceOneFrame(t, fill: true),
      ),
    );
  }

  Widget _header(EdgeInsets pad) {
    final count = widget.sr ? _srTotal : _lib.length;
    final totalSec = widget.sr ? _srItems.fold<double>(0, (a, b) => a + b.duration) : _lib.fold<double>(0, (a, b) => a + b.duration);
    final hrs = totalSec / 3600;
    final profile = viceProfileUrl(widget.name, _platformShown);
    final plat = _platformShown;
    final title = widget.name == 'Unknown' ? 'Unsorted' : widget.name;
    final stats = [if (plat.isNotEmpty) plat, '$count video${count == 1 ? '' : 's'}', if (hrs >= 1) '${hrs.round()} h'].join(' · ');
    // YouTube channel layout: back + actions on top, big avatar left of name and stats, pill buttons underneath
    return Padding(
      padding: EdgeInsets.fromLTRB(8, pad.top + 4, 16, 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          ViceIconBtn(icon: Icons.arrow_back_ios_new_rounded, size: 20, onTap: () => Navigator.of(context).maybePop()),
          const Spacer(),
          if (profile != null) ViceIconBtn(icon: Icons.open_in_new_rounded, onTap: () => viceOpenUrl(context, profile)),
        ]),
        const SizedBox(height: 6),
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
            _avatar(76),
            const SizedBox(width: 16),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, maxLines: 2, overflow: TextOverflow.ellipsis, style: VT.heading.copyWith(fontSize: 22)),
                const SizedBox(height: 4),
                Text(stats, maxLines: 1, overflow: TextOverflow.ellipsis, style: VT.meta),
              ]),
            ),
          ]),
        ),
        if (profile != null) ...[
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: VicePress(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => viceOpenUrl(context, profile),
                child: Container(
                  height: 40,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: VC.accent, borderRadius: BorderRadius.circular(20)),
                  child: Text('Open on ${viceProfileLabel(plat)}', style: VT.chip.copyWith(color: Colors.white)),
                ),
              ),
            ),
          ),
        ],
      ]),
    );
  }

  Widget _sortBar() {
    final opts = widget.sr
        ? const [('recommended', 'Recommended'), ('latest', 'Latest'), ('earliest', 'Earliest'), ('random', 'Random'), ('popular', 'Popular'), ('longest', 'Longest'), ('pinned', 'Pinned')]
        : const [('recommended', 'Recommended'), ('latest', 'Latest'), ('earliest', 'Earliest'), ('random', 'Random'), ('popular', 'Popular'), ('pinned', 'Pinned')];
    return Container(
      color: bg,
      child: ViceChipRow(
        labels: [for (final o in opts) o.$2],
        selected: opts.indexWhere((o) => o.$1 == _sort),
        onSelected: (i) {
          HapticFeedback.selectionClick();
          setState(() {
            if (opts[i].$1 == 'random') _seed = DateTime.now().millisecondsSinceEpoch;   // tap Random again = a new shuffle
            _sort = opts[i].$1;
          });
        },
      ),
    );
  }

  // ---- cards (YouTube style: full-width picture, title, one line of dates)
  Widget _card({
    required String thumbUrl,
    String? previewUrl,
    String? kickUrl,
    String? vid,
    required String title,
    required String meta,
    required double duration,
    required double resume,
    int pins = 0,
    String? badge,
    required VoidCallback onTap,
    required VoidCallback onOrigin,
    bool opening = false,
    bool srThumb = false,
  }) {
    final frac = duration > 0 && resume > 5 ? (resume / duration).clamp(0.0, 1.0) : 0.0;
    final pic = srThumb
        ? ViceOneFrame(thumbUrl)
        : Image.network(thumbUrl, fit: BoxFit.cover, cacheWidth: 800, gaplessPlayback: true, errorBuilder: (_, __, ___) => const ColoredBox(color: Color(0xFF1B1B25), child: Icon(Icons.movie_outlined, color: Color(0xFF3A3E52))));
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: previewUrl == null
                  ? (vid == null ? _pic(pic, duration, frac, badge, opening) : ViceCardActions(id: vid, child: _pic(pic, duration, frac, badge, opening)))
                  : ViceHoldPreview(vid: vid, previewUrl: previewUrl, kickUrl: kickUrl, child: _pic(pic, duration, frac, badge, opening)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(2, 9, 0, 0),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15, height: 1.25)),
                  const SizedBox(height: 3),
                  Text([if (pins > 0) 'pinned $pins', meta].where((e) => e.isNotEmpty).join(' · '), maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: grey, fontSize: 12.5, height: 1.3)),
                ]),
              ),
              InkResponse(
                onTap: onOrigin,
                radius: 22,
                child: const Padding(padding: EdgeInsets.fromLTRB(10, 2, 4, 6), child: Icon(Icons.open_in_new_rounded, size: 20, color: Color(0xFF9A9FB5))),
              ),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _pic(Widget pic, double duration, double frac, String? badge, bool opening) => Stack(fit: StackFit.expand, children: [
        pic,
        if (duration > 0)
          Positioned(right: 7, bottom: 8, child: Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: const Color(0xB0000000), borderRadius: BorderRadius.circular(6)), child: Text(viceDur(duration), style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w700)))),
        if (badge != null) Positioned(left: 8, top: 8, child: Container(padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3), decoration: BoxDecoration(color: const Color(0xFFF1F1F4), borderRadius: BorderRadius.circular(9)), child: Text(badge, style: const TextStyle(color: Colors.black, fontSize: 10.5, fontWeight: FontWeight.w800)))),
        if (frac > 0) Positioned(left: 0, right: 0, bottom: 0, child: LinearProgressIndicator(value: frac, minHeight: 3, color: accent, backgroundColor: const Color(0x44FFFFFF))),
        if (opening) const Positioned.fill(child: ColoredBox(color: Color(0x88000000), child: Center(child: SizedBox(width: 26, height: 26, child: CircularProgressIndicator(strokeWidth: 2.6, color: accent))))),
      ]);

  Widget _libCard(LibVideo v) => _card(
        thumbUrl: '$kViceFinderBase/api/video/${v.id}/thumb',
        previewUrl: '$kViceFinderBase/api/video/${v.id}/preview',
        vid: v.id,
        title: v.title,
        meta: v.meta(),
        duration: v.duration,
        resume: v.resume,
        pins: v.pinCount,
        onTap: () => ViceFinderFloat.openNativeFrom(context, v.id, v.resume > 5 ? v.resume : 0, slot: _slot),
        onOrigin: () => viceOpenOrigin(context, vid: v.id, source: v.source),
      );

  Widget _srCard(_SrRow r) {
    final soon = r.daysLeft != null && r.daysLeft! < 3;
    final title = r.title.isNotEmpty ? r.title : '${widget.name} · ${r.when == null ? 'Recording' : '${viceDate(r.when!)} · ${viceTime(r.when!)}'}';
    final meta = [if (r.when != null) '${r.ytid != null ? 'Posted' : 'Recorded'} ${viceDate(r.when!)}', if (r.when != null) viceAgo(r.when!)].where((e) => e.isNotEmpty).toList();
    return _card(
      thumbUrl: r.thumb,
      previewUrl: r.ytid != null ? null : '$kViceFinderBase/api/sr/preview/${r.id}',
      kickUrl: '$kViceFinderBase/api/sr/preview/${r.id}?now=1',
      vid: r.id,
      srThumb: true,
      title: title,
      meta: meta.length == 2 ? '${meta[0]} · ${meta[1]}' : meta.join(),
      duration: r.duration,
      resume: r.resume,
      pins: _srPins(r),
      badge: soon ? '${r.daysLeft!.floor()}d left' : null,
      opening: _opening == r.id,
      onTap: () => _playSr(r),
      onOrigin: () => (r.url != null && r.url!.isNotEmpty) ? viceOpenUrl(context, r.url!) : r.ytid != null ? viceOpenUrl(context, 'https://www.youtube.com/watch?v=${r.ytid}') : viceOpenOrigin(context, rid: r.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pad = MediaQuery.of(context).padding;
    final libItems = widget.sr ? const <LibVideo>[] : _libSorted;
    final srItems = widget.sr ? _srSorted : const <_SrRow>[];
    final n = widget.sr ? srItems.length : libItems.length;
    final rows = n == 0 ? const <Widget>[] : _rows(libItems, srItems);
    return ViceBackGuard(child: Scaffold(
      backgroundColor: bg,
      body: RefreshIndicator(
        color: accent,
        backgroundColor: const Color(0xFF16161F),
        edgeOffset: pad.top + 50,
        onRefresh: _load,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: _header(pad)),
            SliverPersistentHeader(pinned: true, delegate: _Pinned(_sortBar(), 48)),
            if (_loading)
              const SliverToBoxAdapter(child: Padding(padding: EdgeInsets.all(50), child: Center(child: SizedBox(width: 26, height: 26, child: CircularProgressIndicator(strokeWidth: 2.6, color: accent)))))
            else if (_err != null)
              SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.all(40), child: Center(child: Text(_err!, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white54)))))
            else if (n == 0)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(40),
                  child: Center(child: Text(_sort == 'pinned' ? 'Nothing pinned here yet. Pin a moment in a video and it shows up here.' : _loadingAll ? 'Loading…' : 'No videos here yet.', textAlign: TextAlign.center, style: const TextStyle(color: Colors.white54))),
                ),
              )
            else
              SliverPadding(
                padding: EdgeInsets.fromLTRB(14, 8, 14, pad.bottom + 110),
                sliver: SliverList(delegate: SliverChildBuilderDelegate((_, i) => rows[i], childCount: rows.length)),
              ),
            if (widget.sr && _loadingAll && !_loading)
              SliverToBoxAdapter(child: Padding(padding: EdgeInsets.only(bottom: pad.bottom + 90), child: Center(child: Text('Loading the rest (${_srItems.length} of $_srTotal)…', style: const TextStyle(color: grey, fontSize: 12))))),
          ],
        ),
      ),
    ));
  }
}
