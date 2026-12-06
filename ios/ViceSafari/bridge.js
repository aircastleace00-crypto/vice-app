/* Connects the in-page Vice skin to the extension: server calls go through the background page
 * (it is allowed to talk to the Vice server from any website). Loaded before vice-skin.js. */
(function () {
  var B = (typeof browser !== 'undefined') ? browser : chrome;
  window.__viceSkinCfg = {
    api: 'https://vice.tailc49f8c.ts.net:8449',
    api_call: function (method, path, body) {
      return new Promise(function (resolve, reject) {
        try {
          var p = B.runtime.sendMessage({ t: 'api', method: method, path: path, body: body || null }, function (r) {
            if (!r) return reject(new Error('no answer'));
            if (r.j !== undefined && r.j !== null) return resolve(r.j);
            reject(new Error(r.err || ('status ' + r.s)));
          });
          if (p && p.then) p.then(function (r) { if (r) { if (r.j !== undefined && r.j !== null) resolve(r.j); else reject(new Error(r.err || 'status ' + r.s)); } }, reject);
        } catch (e) { reject(e); }
      });
    }
  };
})();
