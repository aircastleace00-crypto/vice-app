import "dart:io";
import "package:path_provider/path_provider.dart";

/// Deletes leftover upload copies (picked videos) from the app temp folders.
/// Runs once at launch, before any upload can start.
Future<void> viceCleanTemp() async {
  try {
    final caches = await getTemporaryDirectory(); // <container>/Library/Caches
    final container = caches.parent.parent.path;
    for (final path in [caches.path, "$container/tmp"]) {
      final d = Directory(path);
      if (!await d.exists()) continue;
      await for (final e in d.list(followLinks: false)) {
        try {
          await e.delete(recursive: true);
        } catch (_) {}
      }
    }
  } catch (_) {}
}
