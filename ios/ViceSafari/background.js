/* Vice Player background page: forwards server calls from pages (no page-level cross-site limits). */
var B = (typeof browser !== 'undefined') ? browser : chrome;
var API = 'https://vice.tailc49f8c.ts.net:8449';
B.runtime.onMessage.addListener(function (msg, sender, sendResponse) {
  if (!msg || msg.t !== 'api') return false;
  var ctl = new AbortController(), to = setTimeout(function () { ctl.abort(); }, 60000);
  fetch(API + msg.path, {
    method: msg.method || 'GET',
    headers: { 'Content-Type': 'application/json' },
    body: msg.body ? JSON.stringify(msg.body) : undefined,
    signal: ctl.signal
  }).then(function (r) {
    return r.text().then(function (t) {
      var j = null; try { j = t ? JSON.parse(t) : {}; } catch (e) {}
      sendResponse({ s: r.status, j: j });
    });
  }).catch(function (e) {
    sendResponse({ s: 0, j: null, err: String(e && e.message || e) });
  }).finally(function () { clearTimeout(to); });
  return true;
});
