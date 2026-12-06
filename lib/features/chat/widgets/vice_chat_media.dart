import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';

import '../../../shared/utils/external_link_launcher.dart';
import 'enhanced_image_attachment.dart';
import 'enhanced_video_attachment.dart';

/// One picture, clip or link found in a reply.
class ViceMediaItem {
  const ViceMediaItem(this.kind, this.url);

  /// image, video or link
  final String kind;
  final String url;
}

/// Finds bare picture / clip / page addresses in a reply so they can be shown
/// inline. (Markdown images `![](url)` are already drawn by the markdown
/// renderer and are skipped here.)
class ViceMediaLinks {
  static final RegExp _fence = RegExp(r'```[\s\S]*?```');
  static final RegExp _mdImage = RegExp(r'!\[[^\]]*\]\(\s*<?([^)\s>]+)');
  static final RegExp _url = RegExp(r'''https?://[^\s<>()\[\]"'`]+''');
  static final Map<String, List<ViceMediaItem>> _memo = {};

  static const _video = {'mp4', 'mov', 'm4v', 'webm', 'm3u8'};
  static const _image = {'png', 'jpg', 'jpeg', 'gif', 'webp'};

  static String _ext(String url) {
    final path = Uri.tryParse(url)?.path ?? '';
    final i = path.lastIndexOf('.');
    if (i < 0 || path.length - i > 6) return '';
    return path.substring(i + 1).toLowerCase();
  }

  static List<ViceMediaItem> extract(String text, {int max = 4}) {
    if (!text.contains('http')) return const [];
    final hit = _memo[text];
    if (hit != null) return hit;
    final body = text.replaceAll(_fence, ' ');
    final skip = {for (final m in _mdImage.allMatches(body)) m.group(1)!};
    final seen = <String>{};
    final out = <ViceMediaItem>[];
    var links = 0;
    for (final m in _url.allMatches(body)) {
      var u = m.group(0)!;
      u = u.replaceFirst(RegExp(r'[.,;:!?*_]+$'), '');
      if (u.length < 10 || skip.contains(u) || !seen.add(u)) continue;
      final e = _ext(u);
      if (_video.contains(e)) {
        out.add(ViceMediaItem('video', u));
      } else if (_image.contains(e)) {
        out.add(ViceMediaItem('image', u));
      } else if (links < 3) {
        links++;
        out.add(ViceMediaItem('link', u));
      }
      if (out.length >= max) break;
    }
    if (_memo.length > 60) _memo.clear();
    return _memo[text] = out;
  }
}

/// Inline pictures, video clips and link preview cards under a reply.
class ViceChatMedia extends StatelessWidget {
  const ViceChatMedia({super.key, required this.items});
  final List<ViceMediaItem> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final it in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: switch (it.kind) {
                'video' => RepaintBoundary(
                    child: EnhancedVideoAttachment(
                      key: ValueKey('vm_video_${it.url}'),
                      attachmentId: it.url,
                      constraints: const BoxConstraints(maxWidth: 500),
                    ),
                  ),
                'image' => RepaintBoundary(
                    child: EnhancedImageAttachment(
                      key: ValueKey('vm_image_${it.url}'),
                      attachmentId: it.url,
                      isMarkdownFormat: true,
                      constraints: const BoxConstraints(maxWidth: 500, maxHeight: 400),
                    ),
                  ),
                _ => ViceLinkPreview(key: ValueKey('vm_link_${it.url}'), url: it.url),
              },
            ),
        ],
      ),
    );
  }
}

class _Meta {
  const _Meta(this.title, this.description, this.image);
  final String title;
  final String description;
  final String image;
}

/// A tappable card: picture, title and site of a web page.
class ViceLinkPreview extends StatefulWidget {
  const ViceLinkPreview({super.key, required this.url});
  final String url;

  static final Map<String, Future<_Meta?>> _cache = {};

  static Future<_Meta?> _fetch(String url) async {
    try {
      final client = http.Client();
      try {
        final req = http.Request('GET', Uri.parse(url))
          ..headers['User-Agent'] = 'Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 Mobile/15E148'
          ..headers['Accept'] = 'text/html';
        final res = await client.send(req).timeout(const Duration(seconds: 6));
        final type = res.headers['content-type'] ?? '';
        if (res.statusCode >= 400 || !type.contains('html')) return null;
        final buf = <int>[];
        await for (final chunk in res.stream.timeout(const Duration(seconds: 6))) {
          buf.addAll(chunk);
          if (buf.length > 120000) break;
        }
        final html = utf8.decode(buf, allowMalformed: true);
        String? meta(String prop) {
          for (final pat in [
            RegExp('<meta[^>]+(?:property|name)=["\']$prop["\'][^>]*content=["\']([^"\']*)["\']', caseSensitive: false),
            RegExp('<meta[^>]+content=["\']([^"\']*)["\'][^>]*(?:property|name)=["\']$prop["\']', caseSensitive: false),
          ]) {
            final m = pat.firstMatch(html);
            if (m != null && m.group(1)!.trim().isNotEmpty) return m.group(1)!.trim();
          }
          return null;
        }

        var title = meta('og:title') ?? meta('twitter:title') ?? '';
        if (title.isEmpty) {
          final t = RegExp(r'<title[^>]*>([\s\S]*?)</title>', caseSensitive: false).firstMatch(html);
          title = t?.group(1)?.trim() ?? '';
        }
        var img = meta('og:image') ?? meta('twitter:image') ?? '';
        if (img.isNotEmpty) img = Uri.parse(url).resolve(img).toString();
        String clean(String s) => s
            .replaceAll('&amp;', '&')
            .replaceAll('&quot;', '"')
            .replaceAll('&#39;', "'")
            .replaceAll('&#x27;', "'")
            .replaceAll(RegExp(r'\s+'), ' ');
        if (title.isEmpty && img.isEmpty) return null;
        return _Meta(clean(title), clean(meta('og:description') ?? meta('description') ?? ''), img);
      } finally {
        client.close();
      }
    } catch (_) {
      return null;
    }
  }

  @override
  State<ViceLinkPreview> createState() => _ViceLinkPreviewState();
}

class _ViceLinkPreviewState extends State<ViceLinkPreview> {
  late final Future<_Meta?> _meta = ViceLinkPreview._cache.putIfAbsent(widget.url, () => ViceLinkPreview._fetch(widget.url));

  @override
  Widget build(BuildContext context) {
    final host = Uri.tryParse(widget.url)?.host.replaceFirst(RegExp(r'^www\.'), '') ?? widget.url;
    return FutureBuilder<_Meta?>(
      future: _meta,
      builder: (context, snap) {
        final m = snap.data;
        final title = (m != null && m.title.isNotEmpty) ? m.title : host;
        return Material(
          color: const Color(0xFF1A1A22),
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => launchExternalLink(widget.url, scope: 'chat/link-preview'),
            child: Container(
              constraints: const BoxConstraints(minHeight: 64, maxWidth: 500),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF43189A).withValues(alpha: 0.8)),
              ),
              child: Row(
                children: [
                  if (m != null && m.image.isNotEmpty)
                    ClipRRect(
                      borderRadius: const BorderRadius.horizontal(left: Radius.circular(13)),
                      child: SizedBox(
                        width: 84,
                        height: 84,
                        child: Image.network(m.image, fit: BoxFit.cover, errorBuilder: (_, _, _) => const ColoredBox(color: Color(0xFF241446), child: Icon(Icons.link, color: Color(0xFFF1F1F4)))),
                      ),
                    )
                  else
                    const SizedBox(width: 56, height: 64, child: Icon(Icons.link, color: Color(0xFFF1F1F4))),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600)),
                          if (m != null && m.description.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 2), child: Text(m.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12.5, color: Colors.white60))),
                          const SizedBox(height: 3),
                          Text(host, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: Color(0xFFF1F1F4))),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
