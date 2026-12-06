import 'package:flutter/material.dart';

import '../vice_native_player.dart';

/// One player for everything: Drive, clips, Photos and the Video finder all open the native player.
class ViceVideoPlayerPage extends StatelessWidget {
  const ViceVideoPlayerPage({super.key, required this.url, required this.title, this.id});

  final String url;
  final String title;
  final String? id;

  @override
  Widget build(BuildContext context) {
    return ViceNativePlayer(
      id: id ?? '',
      url: url,
      title: title,
      onClose: (_) => Navigator.of(context).maybePop(),
    );
  }
}
