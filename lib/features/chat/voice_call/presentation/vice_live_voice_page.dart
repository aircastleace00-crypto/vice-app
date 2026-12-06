import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:conduit_core/features/chat/providers/chat_providers.dart';
import 'package:conduit_core/models/chat_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/services/navigation_service.dart';

/// Vice live voice: Gemini Live is the ears and the voice. What you say is sent into the chat
/// like a typed message (so it shows as normal bubbles and is saved like any chat); when Vice's
/// reply is complete it is read aloud. The page runs on the server (https port 8444).
/// height of the voice bar while it is open (0 = closed): the chat lifts its bottom by this so nothing hides behind the bar
final ValueNotifier<double> viceVoiceBarHeight = ValueNotifier<double>(0);

const String viceLiveVoiceUrl = 'https://vice.tailc49f8c.ts.net:8444/?compact=1&app=1&bar=1';
/// New standalone call screen (full screen, hands long jobs to Vice and speaks the result when done).
const String viceCallUrl = 'https://vice.tailc49f8c.ts.net:8444/call?app=1';
const String _viceHost = 'vice.tailc49f8c.ts.net';

OverlayEntry? _viceVoiceEntry;

/// Show the voice panel (does nothing if it is already open).
void openViceLiveVoice({bool panel = true}) {
  if (_viceVoiceEntry != null) return;
  // The words you say land in the chat, so make sure the chat is on screen.
  if (NavigationService.currentRoute != Routes.chat) {
    NavigationService.navigateToChat();
  }
  final overlay = NavigationService.navigator?.overlay;
  if (overlay == null) {
    throw StateError('The app is not ready yet. Try again in a moment.');
  }
  FocusManager.instance.primaryFocus?.unfocus(); // put the keyboard away
  _viceVoiceEntry = OverlayEntry(
    builder: (_) => ViceLiveVoicePanel(onClose: closeViceLiveVoice, full: !panel),
  );
  overlay.insert(_viceVoiceEntry!);
}

/// Hide the panel. Removing it also stops the microphone.
void closeViceLiveVoice() {
  _viceVoiceEntry?.remove();
  _viceVoiceEntry = null;
}

class ViceLiveVoicePanel extends StatefulWidget {
  const ViceLiveVoicePanel({super.key, required this.onClose, this.full = false});

  final VoidCallback onClose;
  final bool full;

  @override
  State<ViceLiveVoicePanel> createState() => _ViceLiveVoicePanelState();
}

class _ViceLiveVoicePanelState extends State<ViceLiveVoicePanel> {
  InAppWebViewController? _web;
  ProviderSubscription<List<ChatMessage>>? _sub;
  Set<String> _baseline = <String>{};
  final Set<String> _spoken = <String>{};

  Timer? _kb;
  Timer? _settle;
  ProviderContainer? _container;

  @override
  void initState() {
    super.initState();
    // The chat likes to bring the keyboard back; keep it down while the voice panel is open.
    _kb = Timer.periodic(const Duration(milliseconds: 600), (_) {
      final v = View.of(context).viewInsets.bottom;
      if (v > 0) {
        FocusManager.instance.primaryFocus?.unfocus();
        SystemChannels.textInput.invokeMethod<void>('TextInput.hide');
      }
    });
  }

  @override
  void dispose() {
    viceVoiceBarHeight.value = 0;
    _kb?.cancel();
    _settle?.cancel();
    _sub?.close();
    super.dispose();
  }

  /// Tell the page's log what the app is doing (shows up in the server log).
  void _report(String msg) {
    _web?.evaluateJavascript(
      source: 'window.tl && window.tl(${jsonEncode('app: $msg')})',
    );
  }

  /// The words you said go through the normal send path, exactly as if you had typed them.
  Future<void> _send(String text) async {
    final t = text.trim();
    final ctx = NavigationService.context;
    if (t.isEmpty || ctx == null) return;
    try {
      final container = ProviderScope.containerOf(ctx, listen: false);
      _container = container;
      _sub?.close();
      _baseline = container.read(chatMessagesProvider).map((m) => m.id).toSet();
      _sub = container.listen<List<ChatMessage>>(
        chatMessagesProvider,
        (_, next) => _maybeSpeak(next),
      );
      _report('sending to chat (${_baseline.length} messages before)');
      sendMessageWithContainer(container, t, null).then((_) {
        _report('send finished; ${container.read(chatMessagesProvider).length} messages now');
      }).catchError((Object e, StackTrace st) {
        _report('send ERROR: $e');
      });
    } catch (e) {
      _report('send setup ERROR: $e');
    }
  }

  /// Read the reply aloud once it has stopped changing. The app only flags a reply "complete" about
  /// 30 seconds late (background chores), so waiting for that flag made voice feel dead.
  void _maybeSpeak(List<ChatMessage> messages) {
    for (var i = messages.length - 1; i >= 0; i--) {
      final m = messages[i];
      if (m.role != 'assistant') continue;
      if (_baseline.contains(m.id) || _spoken.contains(m.id)) return;
      if (m.content.trim().isEmpty) return;
      final done = assistantMessageResponseCompleted(m);
      // A long Claude job streams "Working..." steps for minutes: do not read that half-way.
      final agentBusy = m.content.contains('Working...') && !m.content.contains('</details>');
      if (done && !agentBusy) {
        _speak(m);
        return;
      }
      if (agentBusy) return;
      final id = m.id;
      final len = m.content.length;
      _settle?.cancel();
      _settle = Timer(const Duration(milliseconds: 650), () {
        final c = _container;
        if (c == null || _spoken.contains(id)) return;
        for (final x in c.read(chatMessagesProvider).reversed) {
          if (x.id == id) {
            if (x.content.length == len && x.content.trim().isNotEmpty) _speak(x);
            return;
          }
        }
      });
      return;
    }
  }

  void _speak(ChatMessage m) {
    if (_spoken.contains(m.id)) return;
    _spoken.add(m.id);
    _settle?.cancel();
    _report('reply ready, ${m.content.length} chars, reading aloud');
    _web?.evaluateJavascript(
      source: 'window.viceReadAloud && window.viceReadAloud(${jsonEncode(m.content)})',
    );
  }

  Widget _buildPanel(BuildContext context) {
    final mq = MediaQuery.of(context);
    final view = View.of(context);
    final kb = view.viewInsets.bottom / view.devicePixelRatio; // read straight from the screen, not the app's MediaQuery
    final panelH = math.min(92.0 + mq.padding.bottom, mq.size.height * 0.3);
    final lift = panelH - mq.padding.bottom;
    if (viceVoiceBarHeight.value != lift) {
      WidgetsBinding.instance.addPostFrameCallback((_) => viceVoiceBarHeight.value = lift);
    }
    return Positioned(
      left: 0,
      right: 0,
      bottom: kb, // sit above the keyboard if it is up
      height: panelH,
      child: Material(
        color: const Color(0xFF0E0F12),
        elevation: 0,
        clipBehavior: Clip.antiAlias,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
        child: _webView(),
      ),
    );
  }

  Widget _webView() {
    return InAppWebView(
          initialUrlRequest: URLRequest(url: WebUri(widget.full ? viceCallUrl : viceLiveVoiceUrl)),
          initialSettings: InAppWebViewSettings(
            javaScriptEnabled: true,
            mediaPlaybackRequiresUserGesture: false,
            allowsInlineMediaPlayback: true,
            transparentBackground: true,
          ),
          onWebViewCreated: (controller) {
            _web = controller;
            controller.addJavaScriptHandler(
              handlerName: 'viceClose',
              callback: (_) {
                widget.onClose();
                return null;
              },
            );
            controller.addJavaScriptHandler(
              handlerName: 'viceSend',
              callback: (args) {
                if (args.isNotEmpty && args.first is Map) {
                  _send(((args.first as Map)['text'] ?? '').toString());
                }
                return null;
              },
            );
          },
          // Microphone only for the Vice server, nobody else.
          onPermissionRequest: (controller, request) async {
            final ok = request.origin.host == _viceHost;
            return PermissionResponse(
              resources: request.resources,
              action: ok
                  ? PermissionResponseAction.GRANT
                  : PermissionResponseAction.DENY,
            );
          },
        );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.full) {
      return Positioned.fill(
        child: Material(
          color: const Color(0xFF0C0B10),
          child: SafeArea(child: _webView()),
        ),
      );
    }
    return _buildPanel(context);
  }
}
