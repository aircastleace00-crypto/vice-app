import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../shared/utils/conversation_context_menu.dart' show ConduitContextMenu, ConduitContextMenuAction;

/// Haptic-touch (long-press) menu used across Vice's own screens: Open, Open in Safari, Copy link, Share, plus any extras.
Widget viceLinkMenu({
  required Widget child,
  required VoidCallback onOpen,
  String? url,
  String? copyText,
  String? shareText,
  String openLabel = 'Open',
  List<ConduitContextMenuAction> extra = const [],
}) {
  final actions = <ConduitContextMenuAction>[
    ConduitContextMenuAction(
      cupertinoIcon: CupertinoIcons.arrow_up_right_square,
      materialIcon: Icons.open_in_new,
      label: openLabel,
      onSelected: () async => onOpen(),
    ),
    if (url != null) ...[
      ConduitContextMenuAction(
        cupertinoIcon: CupertinoIcons.globe,
        materialIcon: Icons.public,
        label: 'Open in Safari',
        onSelected: () async {
          final u = Uri.tryParse(url);
          if (u != null) await launchUrl(u, mode: LaunchMode.externalApplication);
        },
      ),
      ConduitContextMenuAction(
        cupertinoIcon: CupertinoIcons.doc_on_doc,
        materialIcon: Icons.copy,
        label: 'Copy link',
        onSelected: () async => Clipboard.setData(ClipboardData(text: url)),
      ),
    ],
    if (copyText != null && copyText.trim().isNotEmpty)
      ConduitContextMenuAction(
        cupertinoIcon: CupertinoIcons.text_quote,
        materialIcon: Icons.format_quote,
        label: 'Copy text',
        onSelected: () async => Clipboard.setData(ClipboardData(text: copyText)),
      ),
    if (url != null || shareText != null)
      ConduitContextMenuAction(
        cupertinoIcon: CupertinoIcons.share,
        materialIcon: Icons.ios_share,
        label: 'Share',
        onSelected: () async {
          await SharePlus.instance.share(ShareParams(text: shareText ?? url));
        },
      ),
    ...extra,
  ];
  return ConduitContextMenu(actions: actions, child: child);
}
