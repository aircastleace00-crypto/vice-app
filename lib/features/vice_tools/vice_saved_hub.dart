import 'package:flutter/material.dart';

import 'vice_videos_page.dart';

/// Kept for old callers: Videos and Finds are now tabs of ViceVideosPage (Library / Finds / StreamRecorder / YouTube).
class ViceSavedVideosHub extends StatelessWidget {
  const ViceSavedVideosHub({super.key, this.initialSide = 1});
  final int initialSide; // 0 = Finds, 1 = Videos library
  @override
  Widget build(BuildContext context) => ViceVideosPage(initialTab: initialSide == 0 ? 1 : 0);
}
