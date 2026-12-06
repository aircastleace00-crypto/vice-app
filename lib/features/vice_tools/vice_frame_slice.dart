import 'package:flutter/material.dart';

const int kViceFrames = 16;

/// One frame cut out of the server's 16-frame filmstrip (one wide JPEG).
class ViceFrameSlice extends StatelessWidget {
  const ViceFrameSlice({super.key, required this.url, required this.index});
  final String url;
  final int index;
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (_, c) {
      final w = c.maxWidth, h = c.maxHeight;
      return ClipRect(
        child: OverflowBox(
          alignment: Alignment.topLeft,
          minWidth: 0,
          minHeight: 0,
          maxWidth: w * kViceFrames,
          maxHeight: h,
          child: Transform.translate(
            offset: Offset(-index.clamp(0, kViceFrames - 1) * w, 0),
            child: SizedBox(width: w * kViceFrames, height: h, child: Image.network(url, fit: BoxFit.fill, gaplessPlayback: true, errorBuilder: (_, __, ___) => const ColoredBox(color: Colors.black))),
          ),
        ),
      );
    });
  }
}
