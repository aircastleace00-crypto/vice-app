// GENERATED from vice-safari/shared/vice-skin.js: do not edit by hand.
// The Vice in-page video player (used when the Vice player cannot open a video).
const String viceSkinBridgeJs = r'''(function(){
  if (/(^|\.)(x|twitter|reddit)\.com$/.test(location.hostname)) { window.__viceSkin = 1; return; }   // those pages are dubbed in place by Vice itself
  window.__viceSkinCfg = { debug: function(m){ try { window.flutter_inappwebview.callHandler('viceDbg', 'skin ' + m); } catch(_){} },
    api_call: function(method, path, body){ return window.flutter_inappwebview.callHandler('viceApi', method, path, body ? JSON.stringify(body) : '{}').then(function(r){ if (r && r.j) return r.j; throw new Error('status ' + (r && r.s)); }); } };
})();
''';
const String viceSkinJs = r'''/* Vice in-page video skin.
 * Takes over ANY <video> the person presses play on, in place (no new window):
 * hides the system controls, keeps playback inline, and draws the Vice controls on top.
 * Used by the Safari extension (content script) and as a fallback inside the Vice browser.
 *
 * Safety rules (never leave a video unplayable):
 *  - the original <video> is never moved, re-sourced or replaced; we only control it
 *  - every entry point is wrapped; any error hands the system controls back
 *  - the little x always hands the video back to the system controls
 *  - muted autoplay previews / tiny videos are left completely alone
 */
(function () {
  'use strict';
  if (window.__viceSkin) return;
  window.__viceSkin = 1;

  var CFG = window.__viceSkinCfg || {};
  var API = CFG.api || 'https://vice.tailc49f8c.ts.net:8449';
  var IS_TOP = (function () { try { return window.top === window; } catch (e) { return false; } })();
  var HOSTNAME = location.hostname;

  // ---------- helpers ----------
  var lastGesture = 0;
  var lastPt = null;
  ['touchstart', 'touchend', 'pointerdown', 'pointerup', 'click', 'keydown'].forEach(function (e) {
    addEventListener(e, function (ev) {
      if (ev.isTrusted !== false) {
        lastGesture = Date.now();
        var t = (ev.changedTouches && ev.changedTouches[0]) || (ev.touches && ev.touches[0]) || ev;
        if (t && typeof t.clientX === 'number') lastPt = { x: t.clientX, y: t.clientY, t: Date.now() };
      }
    }, true);
  });
  function hasPt(v) {
    try {
      if (!lastPt || Date.now() - lastPt.t > 5000) return false;
      var r = v.getBoundingClientRect();
      return lastPt.x >= r.left && lastPt.x <= r.right && lastPt.y >= r.top && lastPt.y <= r.bottom;
    } catch (_) { return false; }
  }
  function safe(fn) { return function () { try { return fn.apply(this, arguments); } catch (e) { dbg('err ' + (e && e.message)); } }; }
  function dbg(m) { try { if (CFG.debug) CFG.debug(String(m)); else if (window.__viceSkinDebug) console.log('[vice-skin]', m); } catch (_) {} }
  function fmt(t) {
    if (!isFinite(t) || t < 0) t = 0;
    t = Math.floor(t);
    var h = Math.floor(t / 3600), m = Math.floor(t / 60) % 60, s = t % 60;
    return (h ? h + ':' + (m < 10 ? '0' : '') : '') + m + ':' + (s < 10 ? '0' : '') + s;
  }
  function clamp(x, a, b) { return Math.max(a, Math.min(b, x)); }
  function apiCall(method, path, body) {      // the extension / app supplies the bridge; plain fetch is the last resort
    if (CFG.api_call) return CFG.api_call(method, path, body);
    return fetch(API + path, { method: method, headers: { 'Content-Type': 'application/json' }, body: body ? JSON.stringify(body) : undefined }).then(function (r) { return r.json(); });
  }

  // ---------- global style: hide system controls only on skinned videos ----------
  var PLAYER_WRAPPERS = '.kt-player,.video-js,.jwplayer,.plyr,.mejs__container';
  var STYLE_ID = 'vice-skin-style';
  function ensureStyle() {
    if (document.getElementById(STYLE_ID)) return;
    var s = document.createElement('style');
    s.id = STYLE_ID;
    s.textContent =
      'video[data-vice-skin]::-webkit-media-controls,video[data-vice-skin]::-webkit-media-controls-panel,video[data-vice-skin]::-webkit-media-controls-start-playback-button,' +
      'video[data-vice-skin]::-webkit-media-controls-overlay-play-button{display:none!important;-webkit-appearance:none!important;opacity:0!important}' +
      'video[data-vice-skin]{-webkit-touch-callout:none}' +
      'html[data-vice-fs],html[data-vice-fs] body{background:#000!important}' +
      'html[data-vice-fs] body *{visibility:hidden!important}' +
      'html[data-vice-fs] body video[data-vice-skin]{visibility:visible!important}' +
      '[data-vice-replaced-controls] .fp-controls,[data-vice-replaced-controls] .vjs-control-bar,' +
      '[data-vice-replaced-controls] .jw-controls,[data-vice-replaced-controls] .plyr__controls,' +
      '[data-vice-replaced-controls] .mejs__controls{display:none!important}';
    (document.head || document.documentElement).appendChild(s);
  }

  // ---------- keep videos inline (stops the system full-screen player) ----------
  function prep(v) {
    try {
      if (!v.hasAttribute('playsinline')) v.setAttribute('playsinline', '');
      if (!v.hasAttribute('webkit-playsinline')) v.setAttribute('webkit-playsinline', '');
      try { v.playsInline = true; } catch (_) {}
      if (v.hasAttribute('disablepictureinpicture')) v.removeAttribute('disablepictureinpicture');
      try { v.disablePictureInPicture = false; } catch (_) {}
      v.setAttribute('x-webkit-airplay', 'allow');
    } catch (_) {}
  }

  // ---------- one controller per skinned video ----------
  var skins = new WeakMap();
  // ---------- on-device log: lets the server see what really happened on the phone (POST /api/clientlog -> /tmp/scrub-client.log) ----------
  var vlogN = 0, vlogT0 = Date.now();
  function vinfo(v) {
    try {
      var r = v.getBoundingClientRect();
      return { cls: String(v.className || '').slice(0, 30), src: (v.currentSrc || v.src || '').replace(/^https?:\/\//, '').slice(0, 50), w: Math.round(r.width), h: Math.round(r.height), x: Math.round(r.left), y: Math.round(r.top), p: v.paused ? 1 : 0, d: isFinite(v.duration) ? Math.round(v.duration) : -1, t: Math.round(v.currentTime || 0), ctl: v.hasAttribute('controls') ? 1 : 0, conn: v.isConnected ? 1 : 0, mut: v.muted ? 1 : 0 };
    } catch (_) { return {}; }
  }
  function vlog(ev, data) {
    try {
      if (vlogN > 80 || !/^https?:$/.test(location.protocol)) return;
      vlogN++;
      var body = { app: 'skin', ev: ev, host: HOSTNAME, top: IS_TOP ? 1 : 0, ms: Date.now() - vlogT0, build: 'skin-1206d', d: data || {} };
      if (window.__viceSkinDebug) console.log('[vice-skin] LOG ' + JSON.stringify(body));
      apiCall('POST', '/api/clientlog', body).catch(function () {});
    } catch (_) {}
  }
  window.addEventListener('error', function (e) { vlog('jserror', { m: String(e.message || '').slice(0, 120), f: String(e.filename || '').slice(-40) }); });

  var activeList = [];
  var lastOwn = null;   // where our player was last (rect + time): the next video that starts in that spot is the same watch session (ad -> real video)

  function Skin(v) {
    var self = this;
    this.v = v;
    this.on = false;
    this.fs = false;
    this.rot = false;
    this.speedMode = false;
    this.ctlVisible = false;
    this.hideT = 0;
    this.savedStyle = null;
    this.savedAttrs = {};
    this.raf = 0;
    this.win = 60;
    this.build();
    this.evs = {};
    ['timeupdate', 'durationchange', 'play', 'pause', 'ended', 'waiting', 'playing', 'seeking', 'seeked', 'ratechange', 'progress', 'error', 'loadedmetadata', 'volumechange'].forEach(function (n) {
      var h = safe(function () { self.update(n); });
      self.evs[n] = h;
      v.addEventListener(n, h);
    });
  }

  Skin.prototype.build = function () {
    var self = this, v = this.v;
    var host = document.createElement('div');
    host.setAttribute('data-vice-skin-host', '1');
    host.style.cssText = 'position:fixed;left:0;top:0;width:0;height:0;z-index:2147483646;display:none;pointer-events:auto;contain:layout;touch-action:pan-y;will-change:transform;-webkit-user-select:none;user-select:none;-webkit-tap-highlight-color:transparent';
    var root = host.attachShadow ? host.attachShadow({ mode: 'open' }) : host;
    root.innerHTML =
      '<style>' +
      ':host{all:initial}' +
      '*{box-sizing:border-box;-webkit-tap-highlight-color:transparent}' +
      '.w{position:absolute;inset:0;font:500 13px -apple-system,Helvetica,Arial,sans-serif;color:#fff;overflow:hidden;touch-action:pan-y}' +
      '.shade{position:absolute;inset:0;background:linear-gradient(#000a 0,#0000 22%,#0000 62%,#000b 100%);opacity:0;transition:opacity .18s;pointer-events:none}' +
      '.ui{position:absolute;inset:0;opacity:0;transition:opacity .18s;pointer-events:none}' +
      '.w.show .ui,.w.show .shade{opacity:1}' +
      '.w.show .ui .b,.w.show .ui .tl{pointer-events:auto}' +
      '.b{position:absolute;min-width:44px;height:44px;border:0;background:transparent;color:#fff;display:flex;align-items:center;justify-content:center;border-radius:22px;padding:0 10px;font:600 13px -apple-system,Helvetica,sans-serif;pointer-events:none}' +
      '.b:active{background:#ffffff26}' +
      '.b svg{width:24px;height:24px;fill:#fff;pointer-events:none}' +
      '.top{position:absolute;left:0;right:0;top:0;padding:max(6px,env(safe-area-inset-top)) 6px 0;height:56px;pointer-events:none}' +
      '.top .t{position:absolute;left:56px;right:150px;top:10px;height:36px;line-height:36px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;font-weight:600;opacity:.92}' +
      '#x{left:4px;top:6px}#sv{right:98px;top:6px}#pip{right:50px;top:6px}' +
      '.top,.thin,#pp,#sp{display:none}.w.fs .top{display:block}.w.fs .thin{display:block}.w.fs #pp,.w.fs #sp{display:flex}' +
      '.mid{position:absolute;left:50%;top:50%;width:76px;height:76px;margin:-38px 0 0 -38px;border-radius:38px;background:#00000073;-webkit-backdrop-filter:blur(8px);backdrop-filter:blur(8px);display:flex;align-items:center;justify-content:center;pointer-events:none;transition:transform .12s,opacity .18s;opacity:0}' +
      '.w.show .mid{opacity:1;pointer-events:auto}' +
      '.mid svg{width:38px;height:38px;fill:#fff}' +
      '.mid:active{transform:scale(.92)}' +
      '.bot{position:absolute;left:0;right:0;bottom:0;padding:0 10px max(8px,env(safe-area-inset-bottom));height:120px;pointer-events:none}' +
      '.tm{position:absolute;left:14px;bottom:max(84px,calc(env(safe-area-inset-bottom) + 76px));font-variant-numeric:tabular-nums;font-weight:600;text-shadow:0 1px 3px #000}' +
      '.tm .d{opacity:.7}' +
      '.tl{position:absolute;left:12px;right:12px;bottom:max(42px,calc(env(safe-area-inset-bottom) + 34px));height:44px;touch-action:none;outline:0}' +
      '.tl:focus-visible{outline:2px solid #fff;border-radius:6px}' +
      '.tl .tr{position:absolute;left:0;right:0;top:20px;height:4px;border-radius:2px;background:#ffffff40;overflow:hidden}' +
      '.tl .bf{position:absolute;left:0;top:0;bottom:0;background:#ffffff40}' +
      '.tl .pg{position:absolute;left:0;top:0;bottom:0;background:#fff}' +
      '.tl .kn{position:absolute;top:15px;width:14px;height:14px;margin-left:-7px;border-radius:7px;background:#fff;box-shadow:0 0 6px #000a}' +
      '.tl.dr .kn{transform:scale(1.35)}' +
      '.thin{position:absolute;left:0;right:0;top:0;height:20px;pointer-events:none!important}' +
      '.thin .tr{position:absolute;left:0;right:0;top:3px;height:2px;background:#ffffff33}' +
      '.thin .wn{position:absolute;top:2px;height:4px;border:1px solid #ffffffa6;border-radius:2px;background:#ffffff1f}' +
      '.thin .pg{position:absolute;left:0;top:3px;height:2px;background:#fff}' +
      '.thin .kn{position:absolute;top:0;width:8px;height:8px;margin-left:-4px;border-radius:4px;background:#fff}' +
      '.row{position:absolute;left:0;right:0;bottom:max(2px,calc(env(safe-area-inset-bottom) - 6px));height:44px}' +
      '#pp{left:2px;bottom:0}#fsb{right:2px;bottom:0}#sp{right:102px;bottom:0}#rt{right:52px;bottom:0;display:none}' +
      '.w.fs.land #sp{left:2px;right:auto}.w.fs.land #pp{left:56px}' +
      '.w.fs #rt{display:flex}' +
      '.sp{position:absolute;left:50%;top:18%;transform:translateX(-50%);background:#000a;border-radius:18px;padding:8px 16px;font:700 20px -apple-system,sans-serif;opacity:0;transition:opacity .15s;pointer-events:none}' +
      '.sp.on{opacity:1}' +
      '.hint{position:absolute;top:44%;font:700 15px -apple-system,sans-serif;background:#000a;border-radius:18px;padding:8px 14px;opacity:0;transition:opacity .2s;pointer-events:none}' +
      '.hint.on{opacity:1}' +
      '#hl{left:14%}#hr{right:14%}' +
      '.spin{position:absolute;left:50%;top:50%;width:44px;height:44px;margin:-22px;border:3px solid #ffffff40;border-top-color:#fff;border-radius:50%;animation:s 0.8s linear infinite;display:none;pointer-events:none}' +
      '.w.buf .spin{display:block}@keyframes s{to{transform:rotate(360deg)}}' +
      '.err{position:absolute;left:12%;right:12%;top:38%;background:#000d;border-radius:14px;padding:14px;text-align:center;display:none}' +
      '.w.bad .err{display:block}.w.bad .mid{display:none}' +
      '.toast{position:absolute;left:50%;bottom:130px;transform:translateX(-50%);background:#000c;border-radius:18px;padding:8px 14px;opacity:0;transition:opacity .2s;pointer-events:none;white-space:nowrap}' +
      '.toast.on{opacity:1}' +
            '</style>' +
      '<div class="w paused" id="w">' +
      '<div class="shade"></div>' +
      '<div class="spin"></div>' +
      '<div class="err">This video could not play here.<br><br><button class="b" id="eb" style="position:static;margin:auto;background:#ffffff33;pointer-events:auto">Give it back to the page</button></div>' +
      '<div class="sp" id="spl"></div><div class="hint" id="hl"></div><div class="hint" id="hr"></div>' +
      '<div class="toast" id="to"></div>' +
      '<div class="ui">' +
      '<div class="top"><button class="b" id="x" aria-label="Close">' + svg('M18 6L6 18M6 6l12 12', 1) + '</button><div class="t" id="tt"></div>' +
      '<button class="b" id="sv" aria-label="Save to Vice">' + svg('M5 3h14v18l-7-4-7 4z') + '</button>' +
      '<button class="b" id="pip" aria-label="Picture in picture"><svg viewBox="0 0 24 24"><path fill-rule="evenodd" d="M3 5h18v14H3zM5 7v10h14V7zM11 11h8v6h-8z"/></svg></button>' +
      '</div>' +
      '<div class="mid" id="mid"></div>' +
      '<div class="thin" id="thin"><div class="tr"></div><div class="wn" id="wn"></div><div class="pg" id="tpg"></div><div class="kn" id="tkn"></div></div>' +
      '<div class="tm"><span id="cur">0:00</span> <span class="d">/ <span id="dur">0:00</span></span></div>' +
      '<div class="tl" id="tl" role="slider" tabindex="0" aria-label="Seek" aria-valuemin="0" aria-valuemax="0" aria-valuenow="0"><div class="tr"><div class="bf" id="bf"></div><div class="pg" id="pg"></div></div><div class="kn" id="kn"></div></div>' +
      '<div class="row"><button class="b" id="pp" aria-label="Play"></button><button class="b" id="sp" aria-label="Speed">1x</button><button class="b" id="rt" aria-label="Rotate">' + svg('M7 4v4H3M7 8a9 9 0 1 1-2 6', 1) + '</button><button class="b" id="fsb" aria-label="Full screen">' + svg('M4 4h6v2H6v4H4zM14 4h6v6h-2V6h-4zM4 14h2v4h4v2H4zM18 14h2v6h-6v-2h4z') + '</button></div>' +
      '</div></div>';
    this.host = host;
    this.root = root;
    function $(id) { return root.getElementById ? root.getElementById(id) : root.querySelector('#' + id); }
    this.$ = $;
    this.w = $('w');
    this.setPlayIcon(false);

    // buttons
    function btn(id, fn) {
      var el = $(id);
      var h = safe(function (e) { e.preventDefault(); e.stopPropagation(); fn.call(self, e); self.poke(); });
      el.addEventListener('click', h);
      el.addEventListener('touchend', function (e) { e.stopPropagation(); });
    }
    btn('pp', function () { this.toggle(); });
    btn('mid', function () { this.toggle(); });
    btn('x', function () { this.deactivate(true); });
    btn('eb', function () { this.deactivate(true); });
    btn('fsb', function () { this.fs ? this.exitFs() : this.enterFs(); });
    btn('rt', function () { this.rot = !this.rot; this.applyFsGeometry(); });
    btn('pip', function () { this.pip(); });
    btn('sp', function () { this.toggleSpeedMode(); });
    btn('sv', function () { this.save(); });
    $('mid').innerHTML = svgBig(false);

    this.bindTimelines();
    this.bindSurface();
  };

  function svg(path, stroke) {
    return '<svg viewBox="0 0 24 24"' + (stroke ? ' style="fill:none;stroke:#fff;stroke-width:2.2;stroke-linecap:round"' : '') + '><path d="' + path + '"/></svg>';
  }
  function svgBig(playing) {
    return playing ? '<svg viewBox="0 0 24 24"><path d="M6 5h4v14H6zM14 5h4v14h-4z"/></svg>' : '<svg viewBox="0 0 24 24"><path d="M8 5v14l11-7z"/></svg>';
  }
  Skin.prototype.setPlayIcon = function (playing) {
    var pp = this.$('pp');
    pp.innerHTML = playing ? svg('M6 5h4v14H6zM14 5h4v14h-4z') : svg('M8 5v14l11-7z');
    this.$('mid').innerHTML = svgBig(playing);
    this.w.classList.toggle('paused', !playing);
  };

  // ---------- surface gestures: tap, double-tap seek, drag seek / speed slide ----------
  Skin.prototype.bindSurface = function () {
    var self = this, w = this.w;
    var st = null, lastTap = 0, lastX = 0;
    w.addEventListener('touchstart', safe(function (e) {
      if (e.target !== w && !(e.target.classList && (e.target.classList.contains('shade')))) { if (!this.isSurface(e.target)) return; }
      if (e.touches.length !== 1) { st = null; return; }
      var t = e.touches[0];
      st = { x: t.clientX, y: t.clientY, t0: Date.now(), moved: false, base: self.v.currentTime, rate: self.v.playbackRate, vol: 0, sy: window.scrollY || 0, vert: false, dy: 0 };
    }).bind(this), { passive: true });
    w.addEventListener('touchmove', safe(function (e) {
      if (!st) return;
      var t = e.touches[0], dx = t.clientX - st.x, dy = t.clientY - st.y;
      if (!st.moved && Math.abs(dx) < 10 && Math.abs(dy) < 10) return;
      st.moved = true;
      if (Math.abs(dy) > Math.abs(dx) * 1.2) {
        // vertical: the page scrolls (not full screen); in full screen it is the exit / enter swipe
        st.vert = true; st.dy = dy;
        if (self.fs && e.cancelable) e.preventDefault();
        return;
      }
      if (st.vert) return;
      e.preventDefault();
      var wd = self.geomW();
      if (self.speedMode) {
        var r = clamp(Math.round((st.rate + Math.round(dx / 120) * 0.25) * 4) / 4, 0.25, 4);
        self.setRate(r);
      } else if (Math.abs(dx) >= Math.abs(dy)) {
        var span = Math.min(self.v.duration || 120, 180);
        var to = clamp(st.base + (dx / wd) * span, 0, self.v.duration || 0);
        self.v.currentTime = to;
        self.say(fmt(to), 'spl');
      }
    }), { passive: false });
    w.addEventListener('touchend', safe(function (e) {
      if (!st) return;
      var s = st; st = null;
      if (s.moved && s.vert) {
        if (self.fs && s.dy > 70) self.exitFs();
        else if (!self.fs && s.dy < -80 && Date.now() - s.t0 < 450 && Math.abs((window.scrollY || 0) - s.sy) < 4) self.enterFs();
        return;
      }
      if (s.moved) { self.hideSay('spl'); self.poke(); return; }
      if (Date.now() - s.t0 > 500) return;
      var now = Date.now(), x = s.x, r = w.getBoundingClientRect();
      if (now - lastTap < 320) {
        lastTap = 0;
        var left = x < r.left + r.width / 2;
        self.v.currentTime = clamp(self.v.currentTime + (left ? -10 : 10), 0, self.v.duration || 1e9);
        self.flash(left ? 'hl' : 'hr', left ? '-10s' : '+10s');
        return;
      }
      lastTap = now;
      setTimeout(function () { if (lastTap === now) { lastTap = 0; self.toggleControls(); } }, 330);
    }));
    w.addEventListener('click', function (e) { e.stopPropagation(); });
  };
  Skin.prototype.isSurface = function (t) { return t === this.w || (t.classList && t.classList.contains('shade')); };
  Skin.prototype.geomW = function () { var r = this.w.getBoundingClientRect(); return (this.rot ? r.height : r.width) || 320; };
  Skin.prototype.say = function (txt, id) { var el = this.$(id || 'spl'); el.textContent = txt; el.classList.add('on'); };
  Skin.prototype.hideSay = function (id) { this.$(id || 'spl').classList.remove('on'); };
  Skin.prototype.flash = function (id, txt) { var self = this, el = this.$(id); el.textContent = txt; el.classList.add('on'); setTimeout(function () { el.classList.remove('on'); }, 500); };
  Skin.prototype.toast = function (t) { var el = this.$('to'); el.textContent = t; el.classList.add('on'); setTimeout(function () { el.classList.remove('on'); }, 1800); };

  // ---------- timelines ----------
  Skin.prototype.bindTimelines = function () {
    var self = this, $ = this.$;
    // bottom: full-length scrubber. The finger position IS the position (grab anywhere, tap jumps).
    // Slide the finger up while holding for slower, finer steps (1x, .5x, .25x, .1x).
    var tl = $('tl'), drag = null;
    function fine(dy) { return dy < 40 ? 1 : dy < 90 ? 0.5 : dy < 150 ? 0.25 : 0.1; }
    tl.addEventListener('touchstart', safe(function (e) {
      e.stopPropagation(); if (e.cancelable) e.preventDefault();
      var t = e.touches[0], r = tl.getBoundingClientRect(), d = self.v.duration || 0;
      var tr = tl.querySelector('.tr').getBoundingClientRect();
      var p = clamp((t.clientX - tr.left) / (tr.width || 1), 0, 1);
      drag = { x: t.clientX, y: t.clientY, w: tr.width || 1, base: p * d, moved: false, wasPaused: self.v.paused };
      if (d) { self.v.currentTime = drag.base; self.say(fmt(drag.base), 'spl'); self.update('seek'); }
      tl.classList.add('dr');
    }), { passive: false });
    tl.addEventListener('touchmove', safe(function (e) {
      if (!drag) return; e.preventDefault(); e.stopPropagation();
      var t = e.touches[0], d = self.v.duration || 0; if (!d) return;
      var f = fine(Math.max(0, drag.y - t.clientY));
      drag.moved = true;
      drag.base = clamp(drag.base + ((t.clientX - drag.x) / drag.w) * d * f, 0, d);
      drag.x = t.clientX;
      self.v.currentTime = drag.base;
      self.say(fmt(drag.base) + (f < 1 ? '  (' + f + 'x fine)' : ''), 'spl');
      self.update('seek');
    }), { passive: false });
    var end = safe(function (e) { e.stopPropagation(); drag = null; tl.classList.remove('dr'); self.hideSay('spl'); self.poke(); });
    tl.addEventListener('touchend', end); tl.addEventListener('touchcancel', end);
    // keyboard / VoiceOver (adjustable slider): arrows 5 s, page keys 30 s, home / end
    tl.addEventListener('keydown', safe(function (e) {
      var v = self.v, d = v.duration || 0, k = e.key, step = 0;
      if (k === 'ArrowRight' || k === 'ArrowUp') step = 5; else if (k === 'ArrowLeft' || k === 'ArrowDown') step = -5;
      else if (k === 'PageUp') step = 30; else if (k === 'PageDown') step = -30;
      else if (k === 'Home') { v.currentTime = 0; } else if (k === 'End') { v.currentTime = Math.max(0, d - 1); } else return;
      if (step) v.currentTime = clamp((v.currentTime || 0) + step, 0, d);
      e.preventDefault(); e.stopPropagation(); self.update('seek'); self.poke();
    }));
  };
  Skin.prototype.windowSpan = function () { var d = this.v.duration || 60; return clamp(d, 20, 240); };
  Skin.prototype.windowStart = function () {
    var d = this.v.duration || 0, win = this.windowSpan(), c = this.v.currentTime || 0;
    return clamp(c - win / 2, 0, Math.max(0, d - win));
  };

  // ---------- state sync ----------
  Skin.prototype.update = function (why) {
    if (!this.on) return;
    var v = this.v, $ = this.$;
    var d = v.duration, c = v.currentTime || 0;
    var fin = isFinite(d) && d > 0;
    $('cur').textContent = fmt(c);
    $('dur').textContent = fin ? fmt(d) : 'live';
    if (fin) {
      var ws = this.windowStart(), win = this.windowSpan();
      var pp = clamp(c / d, 0, 1) * 100;
      $('pg').style.width = pp + '%'; $('kn').style.left = pp + '%';
      var tlE = $('tl'); tlE.setAttribute('aria-valuemax', String(Math.floor(d))); tlE.setAttribute('aria-valuenow', String(Math.floor(c))); tlE.setAttribute('aria-valuetext', fmt(c) + ' of ' + fmt(d));
      var b = 0; try { for (var i = 0; i < v.buffered.length; i++) { if (v.buffered.start(i) <= c + 0.5 && v.buffered.end(i) >= c) b = v.buffered.end(i); } } catch (_) {}
      $('bf').style.width = clamp(b / d, 0, 1) * 100 + '%';
      var g = clamp(c / d, 0, 1) * 100;
      $('tpg').style.width = g + '%'; $('tkn').style.left = g + '%';
      $('wn').style.left = (ws / d * 100) + '%'; $('wn').style.width = Math.max(1, win / d * 100) + '%';
    }
    if (why === 'play' || why === 'pause' || why === 'playing' || why === 'ended' || why === 'seek') this.setPlayIcon(!v.paused && !v.ended);
    if (why === 'waiting') this.w.classList.add('buf');
    if (why === 'playing' || why === 'seeked' || why === 'pause') this.w.classList.remove('buf');
    if (why === 'error') { this.w.classList.add('bad'); }
    if (why === 'ratechange') $('sp').textContent = (v.playbackRate === 1 ? '1' : String(+v.playbackRate.toFixed(2))) + 'x';
  };

  // ---------- controls fade ----------
  Skin.prototype.poke = function () {
    var self = this; this.ctlVisible = true; this.w.classList.add('show');
    clearTimeout(this.hideT); this.hideT = 0;
    this.hideT = setTimeout(function () { self.hideT = 0; if (!self.v.paused && !self.speedMode) { self.ctlVisible = false; self.w.classList.remove('show'); } }, 2500);
  };
  Skin.prototype.toggleControls = function () {
    if (this.ctlVisible) { this.ctlVisible = false; this.w.classList.remove('show'); clearTimeout(this.hideT); this.hideT = 0; }
    else this.poke();
  };

  // ---------- actions ----------
  Skin.prototype.toggle = function () {
    var v = this.v;
    if (v.paused || v.ended) { var p = v.play(); if (p && p.catch) p.catch(function () {}); } else v.pause();
  };
  Skin.prototype.setRate = function (r) { this.v.playbackRate = r; this.say(r + 'x', 'spl'); var self = this; clearTimeout(this._rt); this._rt = setTimeout(function () { self.hideSay('spl'); }, 700); };
  Skin.prototype.toggleSpeedMode = function () {
    this.speedMode = !this.speedMode;
    if (this.speedMode) { this.toast('Slide left or right on the picture'); this.$('sp').style.background = '#ffffff40'; }
    else { this.setRate(1); this.$('sp').style.background = ''; }
  };
  Skin.prototype.pip = function () {
    var v = this.v;
    try {
      if (v.webkitSupportsPresentationMode && v.webkitSetPresentationMode) {
        v.webkitSetPresentationMode(v.webkitPresentationMode === 'picture-in-picture' ? 'inline' : 'picture-in-picture');
        return;
      }
      if (document.pictureInPictureEnabled && v.requestPictureInPicture) {
        if (document.pictureInPictureElement === v) document.exitPictureInPicture(); else v.requestPictureInPicture();
        return;
      }
    } catch (e) { dbg('pip ' + e); }
    this.toast('Picture in picture is not available for this video');
  };
  Skin.prototype.pipSupported = function () {
    var v = this.v;
    try { if (v.webkitSupportsPresentationMode && v.webkitSupportsPresentationMode('picture-in-picture')) return true; } catch (_) {}
    return !!(document.pictureInPictureEnabled && v.requestPictureInPicture);
  };
  Skin.prototype.save = function () {
    var self = this;
    var link = IS_TOP ? location.href : (document.referrer || location.href);
    this.toast('Saving...');
    apiCall('POST', '/api/add/link', { url: link }).then(function (j) { self.toast(j && j.error ? j.error : 'Saved to Vice'); }, function () { self.toast('Could not reach Vice'); });
  };

  // ---------- in-page full screen (never the system player) ----------
  Skin.prototype.enterFs = function () {
    var v = this.v, self = this;
    if (this.fs) return;
    this.savedStyle = v.getAttribute('style');
    this.savedBody = document.documentElement.style.overflow;
    this.fs = true;
    this.w.classList.add('fs');
    if (!IS_TOP) { try { parent.postMessage({ viceSkinFs: 1, on: true }, '*'); } catch (_) {} }
    document.documentElement.style.setProperty('overflow', 'hidden', 'important');
    this.showBackdrop(true);
    this.applyFsGeometry();
    this.poke();
    try { if (screen.orientation && screen.orientation.lock) screen.orientation.lock('landscape').catch(function () {}); } catch (_) {}
    setTimeout(safe(function () {
      // Fallback ladder: if a parent element trapped our fixed box (transform/filter) the picture is not full-size.
      var r = v.getBoundingClientRect();
      var okW = Math.abs(r.width - (self.rot ? innerHeight : innerWidth)) < 4 && Math.abs(r.height - (self.rot ? innerWidth : innerHeight)) < 4;
      if (self.fs && !okW) { vlog('fs-trapped', { v: vinfo(v) }); self.exitFs(); self.systemFs(); return; }
      self.fsGuard(0);
    }), 250);
  };
  // Fail-safes so fullscreen can never leave a black screen: look at what is really on top at the centre of the screen.
  //  1) backdrop on top -> remove it (the page is hidden by the html[data-vice-fs] rule anyway)
  //  2) something else on top that is not the video or our controls -> hide it, then check again
  //  3) still not the video after that -> leave our fullscreen and hand the video to the system player
  Skin.prototype.fsGuard = function (n) {
    var self = this, v = this.v;
    if (!this.fs) return;
    try {
      var vw = this.rot ? innerHeight : innerWidth, vh = this.rot ? innerWidth : innerHeight;
      var cx = innerWidth / 2, cy = innerHeight / 2;
      var hostEl = this.host, hv = hostEl.style.visibility;
      hostEl.style.visibility = 'hidden';            // look underneath our own controls (no repaint happens inside this synchronous check)
      var top = document.elementFromPoint(cx, cy);
      hostEl.style.visibility = hv;
      var good = !top || top === v;
      if (!good) {
        var isBackdrop = top.hasAttribute && top.hasAttribute('data-vice-skin-backdrop');
        vlog('fs-cover', { n: n, top: (top.tagName || '') + '.' + String(top.className || '').slice(0, 30), backdrop: isBackdrop ? 1 : 0 });
        if (isBackdrop) { top.style.display = 'none'; }
        else if (n >= 1) { top.style.setProperty('visibility', 'hidden', 'important'); }
        hostEl.style.visibility = 'hidden';
        var again = document.elementFromPoint(cx, cy);
        hostEl.style.visibility = hv;
        var ok2 = !again || again === v;
        if (!ok2 && n >= 2) { vlog('fs-giveup', { top: (again.tagName || '') }); this.exitFs(); this.systemFs(); return; }
      }
    } catch (_) {}
    if (n < 6) setTimeout(safe(function () { self.fsGuard(n + 1); }), n < 2 ? 500 : 1500);
  };
  Skin.prototype.systemFs = function () {
    var v = this.v;
    try { if (v.requestFullscreen) { v.requestFullscreen(); return; } } catch (_) {}
    try { if (v.webkitEnterFullscreen) v.webkitEnterFullscreen(); } catch (_) {}
  };
  // Safari cannot hide its own bars from a page. Cover the whole page in black (including under the
  // translucent bars) and tint the bars black so no page colour shows as a border.
  Skin.prototype.showBackdrop = function (on) {
    try {
      if (on) {
        if (!this.backdrop) {
          var b = document.createElement('div');
          b.setAttribute('data-vice-skin-backdrop', '1');
          b.style.cssText = 'position:fixed;left:-50px;top:-50px;right:-50px;bottom:-50px;background:#000;z-index:2147483644;touch-action:none';
          b.addEventListener('touchmove', function (e) { if (e.cancelable) e.preventDefault(); }, { passive: false });
          this.backdrop = b;
        }
        document.documentElement.appendChild(this.backdrop);
        document.documentElement.setAttribute('data-vice-fs', '1');
        var m = document.querySelector('meta[name="theme-color"]:not([data-vice-theme])');
        this.themeOld = m ? m.getAttribute('content') : null;
        if (!this.themeMeta) { this.themeMeta = document.createElement('meta'); this.themeMeta.name = 'theme-color'; this.themeMeta.setAttribute('data-vice-theme', '1'); }
        this.themeMeta.content = '#000000';
        document.head && document.head.appendChild(this.themeMeta);
        if (m) m.setAttribute('content', '#000000');
        this.themeEl = m;
      } else {
        if (this.backdrop) this.backdrop.remove();
        document.documentElement.removeAttribute('data-vice-fs');
        if (this.themeMeta) this.themeMeta.remove();
        if (this.themeEl) { if (this.themeOld == null) this.themeEl.removeAttribute('content'); else this.themeEl.setAttribute('content', this.themeOld); }
        this.themeEl = null;
      }
    } catch (_) {}
  };
  Skin.prototype.applyFsGeometry = function () {
    var v = this.v, w = this.w;
    var vw = innerWidth, vh = innerHeight;
    w.classList.toggle('land', this.rot ? true : vw > vh);
    var base = 'position:fixed!important;margin:0!important;padding:0!important;max-width:none!important;max-height:none!important;background:#000!important;object-fit:contain!important;z-index:2147483645!important;border:0!important;';
    if (this.rot) {
      v.style.cssText = (this.savedStyle || '') + ';' + base + 'left:0!important;top:0!important;width:' + vh + 'px!important;height:' + vw + 'px!important;transform-origin:0 0!important;transform:translateX(' + vw + 'px) rotate(90deg)!important;';
    } else {
      v.style.cssText = (this.savedStyle || '') + ';' + base + 'left:0!important;top:0!important;width:' + vw + 'px!important;height:' + vh + 'px!important;transform:none!important;';
    }
    this.layout();
  };
  Skin.prototype.exitFs = function () {
    var v = this.v;
    if (!this.fs) return;
    this.fs = false; this.rot = false;
    this.w.classList.remove('fs', 'land');
    if (this.savedStyle == null) v.removeAttribute('style'); else v.setAttribute('style', this.savedStyle);
    this.showBackdrop(false);
    document.documentElement.style.overflow = this.savedBody || '';
    if (!IS_TOP) { try { parent.postMessage({ viceSkinFs: 1, on: false }, '*'); } catch (_) {} }
    try { if (screen.orientation && screen.orientation.unlock) screen.orientation.unlock(); } catch (_) {}
    this.layout();
    if (this.fsOnly) { this.fsOnly = false; this.deactivate(true); }
  };

  // ---------- placement ----------
  Skin.prototype.layout = function () {
    var v = this.v, h = this.host, r = v.getBoundingClientRect();
    if (this.fs && this.rot) {
      h.style.cssText = h.style.cssText.replace(/transform[^;]*;?/g, '');
      h.style.left = '0px'; h.style.top = '0px'; h.style.width = innerHeight + 'px'; h.style.height = innerWidth + 'px';
      h.style.transformOrigin = '0 0'; h.style.transform = 'translateX(' + innerWidth + 'px) rotate(90deg)';
      this._lw = this._lh = null;
      return;
    }
    var visible = r.width > 20 && r.height > 20 && r.bottom > 0 && r.top < innerHeight && r.right > 0 && r.left < innerWidth;
    h.style.display = visible && this.on ? 'block' : 'none';
    var wpx = r.width + 'px', hpx = r.height + 'px';
    if (this._lw !== wpx) { h.style.width = wpx; this._lw = wpx; }
    if (this._lh !== hpx) { h.style.height = hpx; this._lh = hpx; }
    h.style.left = '0px'; h.style.top = '0px';
    h.style.transform = 'translate3d(' + r.left + 'px,' + r.top + 'px,0)';
  };
  Skin.prototype.tick = function () {
    var self = this;
    if (!this.on) return;
    this.layout();
    // the site may re-add controls or remove our host: keep both right
    if (this.v.hasAttribute('controls')) this.v.removeAttribute('controls');
    if (!this.host.isConnected) (document.documentElement).appendChild(this.host);
    this.raf = requestAnimationFrame(function () { self.tick(); });
  };

  // ---------- on / off ----------
  // only one player per page at a time. An ad (pre-roll, outstream, hidden twin) must not steal it from the video the person tapped.
  function activeRival(v) {
    for (var i = 0; i < activeList.length; i++) if (activeList[i].on && activeList[i].v !== v && !activeList[i].fs) return activeList[i];
    return null;
  }
  Skin.prototype.activate = function () {
    if (this.on) return;
    var v = this.v;
    var rival = activeRival(v);
    if (rival) {
      var dn = isFinite(v.duration) ? v.duration : 0, dr = isFinite(rival.v.duration) ? rival.v.duration : 0;
      var nHit = hasPt(v), rHit = hasPt(rival.v);
      var swap = !rival.v.isConnected || rival.v.ended || rival.v.paused || (nHit && !rHit) || (nHit === rHit && dn > dr + 3);
      if (swap) { vlog('swap', { new: vinfo(v), old: vinfo(rival.v), nHit: nHit ? 1 : 0, rHit: rHit ? 1 : 0 }); rival.deactivate(false); }
      else { vlog('skip-rival', { new: vinfo(v), kept: vinfo(rival.v), nHit: nHit ? 1 : 0, rHit: rHit ? 1 : 0 }); return; }
    }
    ensureStyle(); prep(v);
    this.savedAttrs = { controls: v.hasAttribute('controls') };
    v.removeAttribute('controls');
    v.setAttribute('data-vice-skin', '1');
    var wrapper = v.closest(PLAYER_WRAPPERS);
    if (wrapper && wrapper.querySelectorAll('video').length === 1) {
      this.replacedControls = wrapper;
      wrapper.setAttribute('data-vice-replaced-controls', '');
    }
    document.documentElement.appendChild(this.host);
    this.on = true;
    this.w.classList.remove('bad', 'buf');
    this.$('tt').textContent = (document.title || '').slice(0, 80);
    this.$('pip').style.display = this.pipSupported() ? '' : 'none';
    this.layout();
    this.update('play'); this.update('seek');
    this.setPlayIcon(!v.paused);
    this.tick();
    activeList.push(this);
    dbg('activated ' + (v.currentSrc || v.src || '').slice(0, 60));
    try { var rr = v.getBoundingClientRect(); lastOwn = { l: rr.left, t: rr.top, r: rr.right, b: rr.bottom, at: Date.now() }; } catch (_) {}
    vlog('activate', vinfo(v)); this._snaps = 0; this.snapNow(); 
  };
  // a few snapshots after activation so the log shows if the player survives the first seconds
  Skin.prototype.snapNow = function () {
    var self = this;
    if (!this.on || ++this._snaps > 6) return;
    vlog('snap' + this._snaps, { v: vinfo(this.v), hostDisp: this.host.style.display, hostConn: this.host.isConnected ? 1 : 0, fs: this.fs ? 1 : 0, skins: activeList.length, vids: document.querySelectorAll('video').length });
    setTimeout(function () { self.snapNow(); }, this._snaps < 3 ? 700 : 2500);
  };
  Skin.prototype.deactivate = function (restoreNative) {
    var v = this.v;
    vlog('deactivate', { restore: restoreNative ? 1 : 0, v: vinfo(v), on: this.on ? 1 : 0, stack: String((new Error()).stack || '').split('\n').slice(1, 4).join('|').slice(0, 220) });
    if (this.fs) this.exitFs();
    this.on = false;
    cancelAnimationFrame(this.raf);
    this.host.style.display = 'none';
    try { this.host.remove(); } catch (_) {}
    v.removeAttribute('data-vice-skin');
    if (this.replacedControls) {
      this.replacedControls.removeAttribute('data-vice-replaced-controls');
      this.replacedControls = null;
    }
    if (restoreNative && this.savedAttrs && this.savedAttrs.controls) v.setAttribute('controls', '');
    this.dismissed = restoreNative ? Date.now() : 0;
    var i = activeList.indexOf(this); if (i >= 0) activeList.splice(i, 1);
  };

  // ---------- thisvid cookie bar: press 'Got it!' for the person ----------
  if (IS_TOP && /(^|\.)thisvid\.com$/.test(HOSTNAME)) {
    var ck = 0, ckT = setInterval(function () {
      try {
        var els = document.querySelectorAll('a,button,div,span');
        for (var i = 0; i < els.length; i++) {
          var el = els[i];
          if (el.children.length === 0 && /^\s*got it!?\s*$/i.test(el.textContent || '')) { el.click(); clearInterval(ckT); return; }
        }
      } catch (_) {}
      if (++ck > 40) clearInterval(ckT);
    }, 500);
  }

  // ---------- discovery ----------
  function eligible(v) {
    if (!v || v.tagName !== 'VIDEO') return false;
    if (v.closest && v.closest('[data-vice-skin-host]')) return false;
    var r = v.getBoundingClientRect();
    if (r.width < 160 || r.height < 90) return false;
    if (v.loop && v.muted && !v.paused && Date.now() - lastGesture > 3000) return false;   // looping silent clips
    return true;
  }
  function skinFor(v) {
    var s = skins.get(v);
    if (!s) { s = new Skin(v); skins.set(v, s); }
    return s;
  }
  function onPlay(e) {
    var v = e.target;
    try {
      if (!v || v.tagName !== 'VIDEO') return;
      if (Date.now() - (window.__viceHanding || 0) < 6000 && window.__viceHanding) return;   // the Vice player is opening this video
      var s = skins.get(v);
      if (s && s.on) return;
      if (s && s.dismissed && Date.now() - s.dismissed < 4000) return;
      if (!eligible(v)) { vlog('skip-ineligible', vinfo(v)); return; }
      var tapped = Date.now() - lastGesture < 2500;
      if (!tapped && lastOwn && Date.now() - lastOwn.at < 60000 && !(s && s.dismissed)) {
        var rq = v.getBoundingClientRect();
        var ow = Math.min(rq.right, lastOwn.r) - Math.max(rq.left, lastOwn.l), oh = Math.min(rq.bottom, lastOwn.b) - Math.max(rq.top, lastOwn.t);
        if (ow > 0 && oh > 0 && (ow * oh) / Math.max(1, Math.min(rq.width * rq.height, (lastOwn.r - lastOwn.l) * (lastOwn.b - lastOwn.t))) > 0.6) { tapped = true; vlog('continue-session', vinfo(v)); }
      }
      if (!tapped) { vlog('skip-notap', vinfo(v)); return; }                       // autoplay / muted previews stay untouched
      skinFor(v).activate();
    } catch (err) { dbg('onPlay ' + (err && err.message)); }
  }
  document.addEventListener('play', onPlay, true);
  document.addEventListener('playing', onPlay, true);

  // fullscreen-only: when the site/system asks for fullscreen on a video, swap in our player instead
  function takeFs(v) {
    try {
      if (!v || v.tagName !== 'VIDEO' || !eligible(v)) return;
      var s = skinFor(v);
      if (s.fs) return;
      try { if (v.webkitDisplayingFullscreen && v.webkitExitFullscreen) v.webkitExitFullscreen(); } catch (_) {}
      try { var fe = document.fullscreenElement || document.webkitFullscreenElement; if (fe) { (document.exitFullscreen || document.webkitExitFullscreen).call(document); } } catch (_) {}
      s.fsOnly = true;
      s.activate();
      s.enterFs();
      if (!v.paused) { try { v.play(); } catch (_) {} }
    } catch (err) { dbg('takeFs ' + (err && err.message)); }
  }
  function videoIn(el) { return !el ? null : el.tagName === 'VIDEO' ? el : (el.querySelector ? el.querySelector('video') : null); }
  // Site buttons can enter Vice fullscreen before Safari opens its native player.
  // Require a labelled fullscreen control and exactly one nearby video.
  var fullscreenControls = 'button,[role="button"],[aria-label],[title],.vjs-fullscreen-control,.jw-icon-fullscreen,.plyr__control[data-plyr="fullscreen"],.kt-player .fp-fullscreen';
  function fullscreenButtonVideo(button) {
    var known = button.matches('.vjs-fullscreen-control,.jw-icon-fullscreen,[data-plyr="fullscreen"],.kt-player .fp-fullscreen');
    var label = (button.getAttribute('aria-label') || button.getAttribute('title') || button.textContent || '').trim();
    if (!known && !/^(enter\s+)?full[ -]?screen$/i.test(label)) return null;
    for (var container = button.parentElement; container && container !== document.body; container = container.parentElement) {
      var videos = container.querySelectorAll('video');
      if (videos.length === 1) return videos[0];
      if (videos.length > 1) return null;
    }
    return null;
  }
  document.addEventListener('click', function (event) {
    var target = event.target;
    var button = target && target.closest && target.closest(fullscreenControls);
    var video = button && fullscreenButtonVideo(button);
    if (!eligible(video)) return;
    try {
      var skin = skinFor(video);
      skin.fsOnly = !skin.on;
      skin.activate();
      skin.enterFs();
      event.preventDefault();
      event.stopImmediatePropagation();
    } catch (error) {
      dbg('direct fullscreen ' + error.message);
    }
  }, true);
  document.addEventListener('webkitbeginfullscreen', function (e) { takeFs(e.target); }, true);
  ['fullscreenchange', 'webkitfullscreenchange'].forEach(function (n) {
    document.addEventListener(n, function () {
      var fe = document.fullscreenElement || document.webkitFullscreenElement;
      var v = videoIn(fe);
      if (v && !(skins.get(v) && skins.get(v).on)) takeFs(v);
    }, true);
  });

  // keep every video inline from the moment it exists, so the system player never takes over
  function sweep(root) {
    try { var vs = (root.querySelectorAll ? root.querySelectorAll('video') : []); for (var i = 0; i < vs.length; i++) prep(vs[i]); if (root.tagName === 'VIDEO') prep(root); } catch (_) {}
  }
  try {
    new MutationObserver(function (muts) {
      for (var i = 0; i < muts.length; i++) {
        var a = muts[i].addedNodes;
        for (var j = 0; j < a.length; j++) if (a[j].nodeType === 1) sweep(a[j]);
      }
    }).observe(document, { childList: true, subtree: true });
  } catch (_) {}
  sweep(document);
  document.addEventListener('DOMContentLoaded', function () { sweep(document); });
  document.addEventListener('loadstart', function (e) { if (e.target && e.target.tagName === 'VIDEO') prep(e.target); }, true);

  // video in an iframe goes full screen: the top page makes that iframe fill the screen
  if (IS_TOP) {
    var fsFrames = new Map();
    addEventListener('message', function (e) {
      try {
        if (!e.data || !e.data.viceSkinFs) return;
        var frames = document.querySelectorAll('iframe,frame'), f = null;
        for (var i = 0; i < frames.length; i++) if (frames[i].contentWindow === e.source) f = frames[i];
        if (!f) return;
        if (e.data.on) {
          if (!fsFrames.has(f)) fsFrames.set(f, f.getAttribute('style'));
          f.style.cssText = (fsFrames.get(f) || '') + ';position:fixed!important;left:0!important;top:0!important;width:100vw!important;height:100vh!important;max-width:none!important;max-height:none!important;z-index:2147483644!important;border:0!important;background:#000!important;';
        } else if (fsFrames.has(f)) {
          var old = fsFrames.get(f); fsFrames.delete(f);
          if (old == null) f.removeAttribute('style'); else f.setAttribute('style', old);
        }
      } catch (_) {}
    });
  }
  addEventListener('resize', function () { activeList.forEach(function (s) { try { if (s.fs) s.applyFsGeometry(); } catch (_) {} }); });
  addEventListener('pagehide', function () { activeList.slice().forEach(function (s) { try { s.deactivate(false); } catch (_) {} }); });

  // ad pre-roll -> real video hand-over (and other element swaps): move the player to the video that is really playing
  setInterval(function () {
    try {
      if (!activeList.length) return;
      activeList.slice().forEach(function (s) {
        var v = s.v, dead = !v.isConnected || v.ended || (v.paused && v.currentTime === 0 && v.readyState === 0);
        if (!dead || s.fs) return;
        var r = v.isConnected ? v.getBoundingClientRect() : null, vids = document.querySelectorAll('video'), pick = null;
        for (var i = 0; i < vids.length; i++) {
          var c = vids[i];
          if (c === v || (skins.get(c) && skins.get(c).on) || !eligible(c) || c.paused) continue;
          pick = c; break;
        }
        vlog('retarget', { from: vinfo(v), to: pick ? vinfo(pick) : null });
        if (pick) { s.deactivate(false); skinFor(pick).activate(); }
      });
    } catch (_) {}
  }, 800);

  // test / debug hook
  window.__viceSkinApi = { skinFor: skinFor, active: function () { return activeList.length; }, activate: function (v) { skinFor(v).activate(); } };
})();
''';
