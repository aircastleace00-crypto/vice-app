import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import 'video/vice_video_player.dart';
import 'vice_finder_float.dart';

/// test harness only
bool viceBrowserAutoTapTest = false;
const String _viceApi = 'https://vice.tailc49f8c.ts.net:8449';
const String _finderUrl = 'https://vice.tailc49f8c.ts.net:8449/';

// Shows a small "Vice" button on any page that has a video.
const String _detectJs = r'''
(function(){
  if (window.__viceDet) return; window.__viceDet = true;
  var btn = null;
  function has(){
    if (document.querySelector('video')) return true;
    return !!document.querySelector('meta[property="og:video"],meta[property="og:video:url"],meta[name="twitter:player:stream"]');
  }
  function show(on){
    if (on && !btn){
      btn = document.createElement('div');
      btn.textContent = '▶ Vice';
      btn.style.cssText = 'position:fixed;right:12px;bottom:90px;z-index:2147483647;background:#7c5cff;color:#fff;font:600 14px -apple-system,sans-serif;padding:10px 14px;border-radius:22px;box-shadow:0 2px 10px rgba(0,0,0,.5);';
      btn.addEventListener('click', function(e){
        e.preventDefault(); e.stopPropagation();
        var v = document.querySelector('video'); var s = v ? (v.currentSrc || v.src || '') : '';
        window.flutter_inappwebview.callHandler('viceVideoMenu', location.href, s, document.title);
      }, true);
      document.documentElement.appendChild(btn);
    } else if (!on && btn){ btn.remove(); btn = null; }
  }
  setInterval(function(){ show(has()); }, 1500);
  show(has());
})();
''';


// Any video the person taps play on is paused and opened in the Vice native player instead.
const String _nativeJs = r'''
(function(){
  if (window.__viceNP) return; window.__viceNP = true;
  var last = 0, busy = 0;
  ['touchend','pointerup','click'].forEach(function(e){ addEventListener(e, function(){ last = Date.now(); }, true); });
  function topUrl(){ try { return window.top.location.href; } catch(e){ return document.referrer || location.href; } }
  document.addEventListener('play', function(e){
    var v = e.target; if (!v || v.tagName !== 'VIDEO') return;
    if (Date.now() - last > 2500) return;          // muted autoplay previews are left alone
    if (Date.now() - busy < 4000) return; busy = Date.now();
    try { v.pause(); } catch(_) {}
    var s = v.currentSrc || v.src || '';
    var pg = location.href.indexOf('http') === 0 ? location.href : topUrl();
    // in a feed (X / Twitter, Reddit) the page address is the timeline: use the address of the post the tapped video belongs to
    try {
      var h = location.hostname, art, a;
      if (/(^|\.)(x|twitter)\.com$/.test(h)) {
        var self = location.href.match(/^https?:\/\/(?:[a-z]+\.)?(?:x|twitter)\.com\/[^\/?#]+\/status\/\d+/);
        art = v.closest('article');
        if (!self) {   // viewer overlay: only links that are visible on top (not covered by the feed behind) belong to this video
          var vr0 = v.getBoundingClientRect(), bd0 = 1e9, ls0 = document.querySelectorAll('a[href*="/status/"]');
          for (var k0 = 0; k0 < ls0.length; k0++) {
            var r0 = ls0[k0].getBoundingClientRect();
            if (r0.width < 2 || r0.bottom < 0 || r0.top > innerHeight) continue;
            var el0 = document.elementFromPoint(Math.min(Math.max(r0.left + r0.width / 2, 1), innerWidth - 1), Math.min(Math.max(r0.top + r0.height / 2, 1), innerHeight - 1));
            if (!el0 || !(ls0[k0] === el0 || ls0[k0].contains(el0) || el0.contains(ls0[k0]))) continue;
            if (!ls0[k0].querySelector('time') && !/\/status\/\d+$/.test(ls0[k0].getAttribute('href') || '')) continue;
            var d0 = Math.abs(r0.top - vr0.bottom) + Math.abs(r0.left - vr0.left) / 4;
            if (d0 < bd0) { bd0 = d0; a = ls0[k0]; }
          }
        }
        window.__viceDbg = location.href + ' | pick=' + (a && a.href);
        if (self) { a = {href: self[0]}; }   // full-screen viewer: the address already names the exact post
        if (!self && !a && art) {
          a = art.querySelector('a[href*="/status/"] time'); a = a ? a.parentElement : art.querySelector('a[href*="/status/"]');
        }
        // full-screen viewer / Explore: no article around the video -> walk up to the nearest block holding a post link
        if (!a) { var n = v.parentElement; for (var q = 0; n && q < 14 && !a; q++, n = n.parentElement) { a = n.querySelector('a[href*="/status/"]'); } }
        if (!a && /\/status\/\d+/.test(location.href)) pg = location.href;
        if (!a && !/\/status\/\d+/.test(pg)) {
          var vr = v.getBoundingClientRect(), bd = 1e9, ls = document.querySelectorAll('a[href*="/status/"]');
          for (var k = 0; k < ls.length; k++) { var rr = ls[k].getBoundingClientRect(); var d = Math.abs(rr.top - vr.bottom) + Math.abs(rr.left - vr.left) / 4; if (d < bd) { bd = d; a = ls[k]; } }
        }
        if (a && a.href) pg = a.href.split('?')[0].replace(/\/(photo|video|analytics)\/.*$/, '');
      } else if (/(^|\.)reddit\.com$/.test(h)) {
        art = v.closest('shreddit-post,article,[data-testid="post-container"]');
        var pl = art && (art.getAttribute('permalink') || (art.querySelector('a[href*="/comments/"]') || {}).href);
        if (pl) pg = pl.indexOf('http') === 0 ? pl : location.origin + pl;
      }
    } catch(_) {}
    var p = window.flutter_inappwebview.callHandler('viceNativePlay', pg, s, document.title, v.currentTime || 0, topUrl());
    p.then(function(r){ if (r && r.play) { busy = Date.now() + 600000; try { v.play(); } catch(_) {} } else { busy = Date.now() + 2000; } });
  }, true);
})();
''';

/// A normal in-app browser for any website. Pages with a video get a "Vice" button
/// (also in the top bar) to add that video to the Video finder.
class ViceBrowserPage extends StatefulWidget {
  const ViceBrowserPage({super.key, this.url = 'https://www.google.com/', this.kiosk = false});
  final String url;

  /// full-screen app-style page: no address bar, just the site (used for X)
  final bool kiosk;

  @override
  State<ViceBrowserPage> createState() => _ViceBrowserPageState();
}

class _ViceBrowserPageState extends State<ViceBrowserPage> {
  InAppWebViewController? _web;
  final _addr = TextEditingController();
  final _focus = FocusNode();
  double _progress = 0;
  bool _nativeOn = true;

  static String _fix(String t) {
    t = t.trim();
    if (t.isEmpty) return 'https://www.google.com/';
    if (RegExp(r'^[a-z]+://', caseSensitive: false).hasMatch(t)) return t;
    if (t.contains('.') && !t.contains(' ')) return 'https://$t';
    return 'https://www.google.com/search?q=${Uri.encodeQueryComponent(t)}';
  }

  Future<void> _go(String t) async {
    _focus.unfocus();
    await _web?.loadUrl(urlRequest: URLRequest(url: WebUri(_fix(t))));
  }

  Future<String> _post(String path, Map<String, dynamic> body) async {
    final c = HttpClient()..connectionTimeout = const Duration(seconds: 10);
    try {
      final r = await c.postUrl(Uri.parse('$_viceApi$path'));
      r.headers.contentType = ContentType.json;
      r.add(utf8.encode(jsonEncode(body)));
      final resp = await r.close();
      final txt = await resp.transform(utf8.decoder).join();
      if (resp.statusCode >= 300) {
        try {
          return 'Error: ${jsonDecode(txt)['error']}';
        } catch (_) {
          return 'Error ${resp.statusCode}';
        }
      }
      return 'ok';
    } catch (e) {
      return 'Could not reach Vice. Is Tailscale on?';
    } finally {
      c.close();
    }
  }

  Future<Map<String, dynamic>?> _resolve(String page, String media, String ref, String title) async {
    final c = HttpClient()..connectionTimeout = const Duration(seconds: 10);
    try {
      final r = await c.postUrl(Uri.parse('$_viceApi/api/webplay/resolve'));
      r.headers.contentType = ContentType.json;
      r.add(utf8.encode(jsonEncode({'page': page, 'media': media, 'referer': ref, 'title': title})));
      final resp = await r.close().timeout(const Duration(seconds: 90));
      final txt = await resp.transform(utf8.decoder).join();
      if (resp.statusCode >= 300) {
        try {
          _toast('${jsonDecode(txt)['error']}');
        } catch (_) {}
        return null;
      }
      return Map<String, dynamic>.from(jsonDecode(txt) as Map);
    } catch (_) {
      _toast('Could not reach Vice. Is Tailscale on?');
      return null;
    } finally {
      c.close();
    }
  }

  void _toast(String m) {
    if (!mounted) return;
    try {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m), duration: const Duration(seconds: 3)));
    } catch (_) {} // a failing pop-up must never stop the video from opening in the Vice player
  }

  Future<void> _menu(String page, String src, String title) async {
    if (!mounted) return;
    final cur = (await _web?.getUrl())?.toString() ?? page;
    final link = cur.startsWith('http') ? cur : page;
    if (!mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Text(title.isEmpty ? link : title, maxLines: 2, overflow: TextOverflow.ellipsis),
          ),
          ListTile(
            leading: const Icon(Icons.manage_search),
            title: const Text('Add this video to Video finder'),
            subtitle: const Text('Vice downloads it, indexes it and you can search it'),
            onTap: () async {
              Navigator.pop(ctx);
              _toast('Sending to Vice...');
              var r = await _post('/api/add/link', {'url': link});
              if (r != 'ok' && src.startsWith('http') && !src.startsWith('blob')) {
                r = await _post('/api/add/link', {'url': src});
              }
              _toast(r == 'ok' ? 'Added. It shows up in the Video finder when it finishes.' : r);
            },
          ),
          ListTile(
            leading: const Icon(Icons.open_in_new),
            title: const Text('Open the Video finder'),
            onTap: () {
              Navigator.pop(ctx);
              ViceFinderFloat.open(context, '$_finderUrl?app=1&t=${DateTime.now().millisecondsSinceEpoch}');
            },
          ),
          ListTile(
            leading: const Icon(Icons.copy),
            title: const Text('Copy page link'),
            onTap: () {
              Clipboard.setData(ClipboardData(text: link));
              Navigator.pop(ctx);
              _toast('Link copied');
            },
          ),
        ]),
      ),
    );
  }

  // short report to the server so problems on the phone can be seen
  Future<void> _clog(String m) async {
    final c = HttpClient()..connectionTimeout = const Duration(seconds: 5);
    try {
      final r = await c.postUrl(Uri.parse('$_viceApi/api/clientlog'));
      r.headers.contentType = ContentType.json;
      r.write(jsonEncode({'app': 'browser', 'm': m}));
      await (await r.close()).drain<void>();
    } catch (_) {
    } finally {
      c.close();
    }
  }

  // Logins Vice already has on the server go into this browser, so sites open signed in.
  Future<void> _syncLogins() async {
    final c = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      final r = await c.getUrl(Uri.parse('$_viceApi/api/webplay/cookies'));
      final resp = await r.close().timeout(const Duration(seconds: 20));
      final j = jsonDecode(await resp.transform(utf8.decoder).join()) as Map;
      final mgr = CookieManager.instance();
      var okN = 0, failN = 0;
      for (final k in (j['cookies'] as List)) {
        final m = k as Map;
        final dom = '${m['domain']}';
        final host = dom.startsWith('.') ? dom.substring(1) : dom;
        final exp = (m['expires'] as num?)?.toInt() ?? 0;
        final okC = await mgr.setCookie(
          url: WebUri('https://$host/'),
          name: '${m['name']}',
          value: '${m['value']}',
          domain: dom,
          path: '${m['path']}',
          isSecure: m['secure'] == true,
          isHttpOnly: m['httpOnly'] == true,
          expiresDate: exp > 0 ? exp * 1000 : null,
        );
        if (okC) {
          okN++;
        } else {
          failN++;
        }
      }
      _clog('logins loaded ok=$okN failed=$failN');
      if (mounted) _toast('Signed-in sites loaded ($okN)');
    } catch (e) {
      _clog('login sync error: $e');
    } finally {
      c.close();
    }
  }
  bool _loginsReady = false;
  bool _xRetried = false;
  bool _tested = false;
  /// test harness only: after the feed loads, tap a video by script

  @override
  void initState() {
    super.initState();
    _syncLogins().whenComplete(() {
      if (mounted) setState(() => _loginsReady = true);
    });
  }

  @override
  void dispose() {
    _addr.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final w = _web;
        if (w != null && await w.canGoBack()) {
          await w.goBack();
        } else if (context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        backgroundColor: widget.kiosk ? Colors.black : null,
        appBar: widget.kiosk ? null : AppBar(
          toolbarHeight: 48,
          leading: IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.of(context).pop()),
          titleSpacing: 0,
          title: SizedBox(
            height: 36,
            child: TextField(
              controller: _addr,
              focusNode: _focus,
              keyboardType: TextInputType.url,
              textInputAction: TextInputAction.go,
              autocorrect: false,
              style: const TextStyle(fontSize: 14),
              decoration: InputDecoration(
                isDense: true,
                filled: true,
                hintText: 'Search or type a website',
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
              ),
              onSubmitted: _go,
            ),
          ),
          actions: [
            IconButton(
              tooltip: 'Play videos in the Vice player',
              icon: Icon(_nativeOn ? Icons.play_circle : Icons.play_circle_outline),
              onPressed: () {
                setState(() => _nativeOn = !_nativeOn);
                _toast(_nativeOn ? 'Videos open in the Vice player' : 'Vice player off: sites play their own video');
              },
            ),
            IconButton(
              tooltip: 'Vice video tools',
              icon: const Icon(Icons.smart_display_outlined),
              onPressed: () async {
                final u = (await _web?.getUrl())?.toString() ?? '';
                final t = await _web?.getTitle() ?? '';
                await _menu(u, '', t);
              },
            ),
            IconButton(icon: const Icon(Icons.refresh), onPressed: () => _web?.reload()),
          ],
          bottom: _progress < 1
              ? PreferredSize(
                  preferredSize: const Size.fromHeight(2),
                  child: LinearProgressIndicator(value: _progress == 0 ? null : _progress, minHeight: 2),
                )
              : null,
        ),
        body: _wrap(!_loginsReady ? const Center(child: CircularProgressIndicator()) : InAppWebView(
          gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
            Factory<OneSequenceGestureRecognizer>(() => EagerGestureRecognizer()),
          },
          initialUrlRequest: URLRequest(url: WebUri(_fix(widget.url))),
          initialUserScripts: UnmodifiableListView<UserScript>([
            UserScript(source: _detectJs, injectionTime: UserScriptInjectionTime.AT_DOCUMENT_END),
            UserScript(source: _nativeJs, injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START, forMainFrameOnly: false),
          ]),
          initialSettings: InAppWebViewSettings(
            javaScriptEnabled: true,
            mediaPlaybackRequiresUserGesture: false,
            allowsInlineMediaPlayback: true,
            allowsBackForwardNavigationGestures: true,
            isInspectable: false,
            useShouldOverrideUrlLoading: true,
            // look like real Safari: X / Reddit redirect unknown in-app browsers out to Safari or their app (x-safari-https://)
            userAgent: 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1',
          ),
          // links to x.com / reddit.com etc. must stay in this browser: iOS would otherwise hand them to the X / Reddit app (universal links).
          // A link tap is cancelled and the same address loaded directly, which iOS does not hand to another app.
          shouldOverrideUrlLoading: (c, nav) async {
            final u = nav.request.url;
            final scheme = u?.scheme ?? '';
            _clog('nav ${nav.navigationType} main=${nav.isForMainFrame} $u');
            if (u == null || scheme == 'about' || scheme == 'blob' || scheme == 'data') return NavigationActionPolicy.ALLOW;
            if (scheme.startsWith('x-safari-')) {
              // "open in Safari" redirect: keep it in here instead
              await c.loadUrl(urlRequest: URLRequest(url: WebUri(u.toString().replaceFirst('x-safari-', ''))));
              return NavigationActionPolicy.CANCEL;
            }
            if (scheme != 'http' && scheme != 'https') return NavigationActionPolicy.CANCEL; // twitter://, intent:// and other app links
            if (nav.isForMainFrame && nav.navigationType == NavigationType.LINK_ACTIVATED) {
              await c.loadUrl(urlRequest: URLRequest(url: u));
              return NavigationActionPolicy.CANCEL;
            }
            return NavigationActionPolicy.ALLOW;
          },
          onLoadStart: (c, url) => _clog('load start $url'),
          onReceivedError: (c, req, err) => _clog('load error ${req.url} ${err.type} ${err.description}'),
          onReceivedHttpError: (c, req, res) => _clog('http error ${req.url} ${res.statusCode}'),
          onLoadStop: (c, url) async {
            _clog('load stop $url');
            final h = url?.host ?? '';
            if (h.endsWith('x.com') || h.endsWith('twitter.com')) {
              dynamic inn = false;
              for (var k = 0; k < 10 && inn != true; k++) {
                inn = await c.evaluateJavascript(source: r'''!!document.querySelector('[data-testid="SideNav_AccountSwitcher_Button"],[data-testid="AppTabBar_Home_Link"]')''');
                if (inn != true) await Future<void>.delayed(const Duration(milliseconds: 700));
              }
              _clog('x page loaded $url signedIn=$inn');
              if (inn != true && !_xRetried && widget.url.contains('x.com')) {
                _xRetried = true;
                _clog('not signed in: loading x.com/home again');
                await Future<void>.delayed(const Duration(milliseconds: 600));
                await c.loadUrl(urlRequest: URLRequest(url: WebUri('https://x.com/home')));
                return;
              }
              final ck = await c.evaluateJavascript(source: 'document.cookie.split("; ").map(function(x){return x.split("=")[0]}).join(",")');
              final ua = await c.evaluateJavascript(source: 'navigator.userAgent');
              _clog('cookies seen by page: $ck | ua=$ua');
              if (viceBrowserAutoTapTest && !_tested) {
                _tested = true;
                await Future<void>.delayed(const Duration(seconds: 4));
                await c.evaluateJavascript(source: r'''(function(){window.scrollBy(0,1400);setTimeout(function(){var v=[].slice.call(document.querySelectorAll('video')).filter(function(x){var r=x.getBoundingClientRect();return r.height>50&&r.bottom>0&&r.top<innerHeight})[0];if(!v){window.__t='novideo';return}try{v.pause()}catch(e){};['touchend','pointerup','click'].forEach(function(e){window.dispatchEvent(new Event(e))});setTimeout(function(){v.play()},300)},2500)})()''');
              }
            }
          },
          onWebViewCreated: (c) {
            _web = c;
            c.addJavaScriptHandler(
              handlerName: 'viceNativePlay',
              callback: (a) async {
                if (!_nativeOn || a.length < 5) return {'play': true};
                final page = '${a[0]}', media = '${a[1]}', title = '${a[2]}', ref = '${a[4]}';
                _clog('video tapped page=$page media=${media.length > 60 ? media.substring(0, 60) : media}');
                _toast('Opening in the Vice player...');
                final r = await _resolve(page, media, ref, title);
                _clog('resolve ${r == null ? 'FAILED' : 'ok'}');
                if (r == null || !mounted) return {'play': true};
                await Navigator.of(context).push(MaterialPageRoute<void>(
                  builder: (_) => ViceVideoPlayerPage(url: '${r['url']}', title: '${r['title'] ?? title}'),
                ));
                return {'native': true};
              },
            );
            c.addJavaScriptHandler(
              handlerName: 'viceVideoMenu',
              callback: (a) {
                _menu('${a.isNotEmpty ? a[0] : ''}', '${a.length > 1 ? a[1] : ''}', '${a.length > 2 ? a[2] : ''}');
                return null;
              },
            );
          },
          onUpdateVisitedHistory: (c, url, _) {
            if (!_focus.hasFocus) _addr.text = url?.toString() ?? '';
          },
          onProgressChanged: (c, p) => setState(() => _progress = p / 100),
          // links that open a new window stay in this browser
          onCreateWindow: (c, action) async {
            final u = action.request.url;
            if (u != null) await c.loadUrl(urlRequest: URLRequest(url: u));
            return false;
          },
        )),
      ),
    );
  }

  Widget _wrap(Widget w) {
    if (!widget.kiosk) return w;
    return SafeArea(
      bottom: false,
      child: Stack(children: [
        Positioned.fill(child: w),
        Positioned(
          top: 4,
          right: 6,
          child: Material(
            color: Colors.black54,
            shape: const CircleBorder(),
            child: InkWell(customBorder: const CircleBorder(), onTap: () => Navigator.of(context).pop(), child: const Padding(padding: EdgeInsets.all(6), child: Icon(Icons.close, size: 18, color: Colors.white70))),
          ),
        ),
        if (_progress < 1) Positioned(top: 0, left: 0, right: 0, child: LinearProgressIndicator(value: _progress == 0 ? null : _progress, minHeight: 2, backgroundColor: Colors.transparent)),
      ]),
    );
  }
}
