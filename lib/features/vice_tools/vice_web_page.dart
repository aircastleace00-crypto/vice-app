import 'package:flutter/gestures.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

/// Opens one of Vice's own web tools full screen inside the app (so it feels native):
/// Photos / Files pickers, inline video and back-swipe all work, and only the Vice server is trusted.
class ViceWebPage extends StatefulWidget {
  const ViceWebPage({super.key, required this.url, required this.title});

  final String url;
  final String title;

  @override
  State<ViceWebPage> createState() => _ViceWebPageState();
}

class _ViceWebPageState extends State<ViceWebPage> {
  InAppWebViewController? _web;
  double _progress = 0;
  String? _error;
  bool _fs = false; // the page's own full-screen mode: hide the app bar

  void _setFs(bool on) {
    if (!mounted || on == _fs) return;
    setState(() => _fs = on);
    SystemChrome.setEnabledSystemUIMode(
      on ? SystemUiMode.immersiveSticky : SystemUiMode.edgeToEdge,
    );
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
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
        appBar: _fs
            ? null
            : AppBar(
                toolbarHeight: 44,
                title: Text(widget.title, style: const TextStyle(fontSize: 16)),
                actions: [
                  IconButton(
                    tooltip: 'Reload',
                    icon: const Icon(Icons.refresh),
                    onPressed: () {
                      setState(() => _error = null);
                      _web?.reload();
                    },
                  ),
                ],
                bottom: _progress < 1
                    ? PreferredSize(
                        preferredSize: const Size.fromHeight(2),
                        child: LinearProgressIndicator(
                          value: _progress == 0 ? null : _progress,
                          minHeight: 2,
                        ),
                      )
                    : null,
              ),
        body: _error != null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.cloud_off,
                        size: 44,
                        color: cs.onSurfaceVariant,
                      ),
                      const SizedBox(height: 12),
                      Text(_error!, textAlign: TextAlign.center),
                      const SizedBox(height: 12),
                      FilledButton(
                        onPressed: () {
                          setState(() => _error = null);
                          _web?.reload();
                        },
                        child: const Text('Try again'),
                      ),
                    ],
                  ),
                ),
              )
            : InAppWebView(
                gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
                  Factory<OneSequenceGestureRecognizer>(() => EagerGestureRecognizer()),
                },
                initialUrlRequest: URLRequest(url: WebUri(widget.url)),
                initialSettings: InAppWebViewSettings(
                  javaScriptEnabled: true,
                  mediaPlaybackRequiresUserGesture: false,
                  allowsInlineMediaPlayback: true,
                  allowsBackForwardNavigationGestures: false,
                  disallowOverScroll: true,
                  enableViewportScale: false,
                  transparentBackground: false,
                  isInspectable: false,
                  cacheEnabled: false,
                  clearCache: true,
                ),
                onWebViewCreated: (c) {
                  _web = c;
                  c.addJavaScriptHandler(
                    handlerName: 'viceFullscreen',
                    callback: (args) {
                      _setFs(args.isNotEmpty && args.first == true);
                      return null;
                    },
                  );
                },
                onProgressChanged: (c, p) =>
                    setState(() => _progress = p / 100),
                onReceivedError: (c, req, err) {
                  if (req.isForMainFrame ?? true) {
                    setState(
                      () => _error =
                          'Could not reach the Vice server. Is Tailscale on?',
                    );
                  }
                },
              ),
      ),
    );
  }
}
