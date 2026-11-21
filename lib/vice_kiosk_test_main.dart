import "package:flutter/material.dart";
import "features/vice_tools/vice_browser_page.dart";
void main() { WidgetsFlutterBinding.ensureInitialized(); viceBrowserAutoTapTest = true; runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: ViceBrowserPage(url: "https://x.com/home", kiosk: true))); }
