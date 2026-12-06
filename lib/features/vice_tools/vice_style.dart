// Vice shared style layer (YouTube-style redesign, 2026-12-06).
// ONE accent: dark purple #43189A on bg #141418. Everything else is neutral grey.
// Every Vice screen should take colours, text styles, chips, tiles, sheets and skeletons from here.
import 'package:flutter/material.dart';

import 'vice_logo.dart';

class VC {
  static const bg = Color(0xFF141418);
  static const surface = Color(0xFF1C1C22);
  static const surface2 = Color(0xFF26262E);
  static const surface3 = Color(0xFF30303A);
  static const divider = Color(0xFF2B2B34);
  static const text = Color(0xFFF1F1F4);
  static const dim = Color(0xFFA3A3AF);
  static const faint = Color(0xFF6E6E7A);
  static const accent = Color(0xFF43189A);
  static const accentHi = Color(0xFF5A28C0); // pressed/hover shade of the same purple
  static const danger = Color(0xFFE5E5EA);   // no red: destructive actions are marked by wording, not colour
  static const barHeight = 56.0;
}

class VT {
  static const title = TextStyle(color: VC.text, fontSize: 15, fontWeight: FontWeight.w600, height: 1.25);
  static const heading = TextStyle(color: VC.text, fontSize: 20, fontWeight: FontWeight.w700);
  static const section = TextStyle(color: VC.text, fontSize: 16, fontWeight: FontWeight.w700);
  static const meta = TextStyle(color: VC.dim, fontSize: 12.5, height: 1.3);
  static const chip = TextStyle(color: VC.text, fontSize: 13.5, fontWeight: FontWeight.w600);
  static const tab = TextStyle(color: VC.dim, fontSize: 10.5, fontWeight: FontWeight.w600);
}

/// Top bar like YouTube: logo on the left, actions on the right (search, hotline bolt, ...).
class ViceTopBar extends StatelessWidget {
  const ViceTopBar({super.key, this.title, this.actions = const [], this.showLogo = true, this.onBack});
  final String? title;
  final List<Widget> actions;
  final bool showLogo;
  final VoidCallback? onBack;
  @override
  Widget build(BuildContext context) => Container(
        color: VC.bg,
        padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
        height: 52 + MediaQuery.of(context).padding.top,
        child: Row(children: [
          if (onBack != null)
            ViceIconBtn(icon: Icons.arrow_back_ios_new_rounded, onTap: onBack!)
          else if (showLogo)
            const Padding(padding: EdgeInsets.only(left: 14, right: 8), child: ViceLogo(size: 28, animate: false)),
          if (title != null) Expanded(child: Text(title!, style: VT.heading, maxLines: 1, overflow: TextOverflow.ellipsis)) else const Spacer(),
          ...actions,
          const SizedBox(width: 4),
        ]),
      );
}

/// 44 pt round icon button (standing UI rule: 44 pt taps).
class ViceIconBtn extends StatelessWidget {
  const ViceIconBtn({super.key, required this.icon, required this.onTap, this.color = VC.text, this.size = 24, this.tooltip});
  final IconData icon;
  final VoidCallback onTap;
  final Color color;
  final double size;
  final String? tooltip;
  @override
  Widget build(BuildContext context) => VicePress(
        scale: 0.86,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: SizedBox(width: 44, height: 44, child: Icon(icon, color: color, size: size, semanticLabel: tooltip)),
        ),
      );
}

/// Horizontally scrolling chip row (YouTube filter chips). Selected = purple fill.
class ViceChipRow extends StatelessWidget {
  const ViceChipRow({super.key, required this.labels, required this.selected, required this.onSelected, this.leading});
  final List<String> labels;
  final int selected;
  final ValueChanged<int> onSelected;
  final Widget? leading;
  @override
  Widget build(BuildContext context) => SizedBox(
        height: 48,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          itemCount: labels.length + (leading != null ? 1 : 0),
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, i) {
            if (leading != null && i == 0) return Center(child: leading);
            final k = i - (leading != null ? 1 : 0);
            return ViceChip(label: labels[k], on: k == selected, onTap: () => onSelected(k));
          },
        ),
      );
}

class ViceChip extends StatelessWidget {
  const ViceChip({super.key, required this.label, this.on = false, required this.onTap, this.icon});
  final String label;
  final bool on;
  final VoidCallback onTap;
  final IconData? icon;
  @override
  Widget build(BuildContext context) => VicePress(
      scale: 0.93,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 32),
          padding: const EdgeInsets.symmetric(horizontal: 13),
          alignment: Alignment.center,
          decoration: BoxDecoration(color: on ? VC.accent : VC.surface2, borderRadius: BorderRadius.circular(9)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            if (icon != null) ...[Icon(icon, size: 16, color: VC.text), const SizedBox(width: 6)],
            Text(label, style: VT.chip),
          ]),
        ),
      ));
}

/// YouTube list row: leading, title + meta, trailing. 56+ pt tall, divider-free.
class ViceTile extends StatelessWidget {
  const ViceTile({super.key, required this.title, this.subtitle, this.leading, this.trailing, this.onTap, this.onLongPress});
  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(children: [
              if (leading != null) ...[leading!, const SizedBox(width: 16)],
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                Text(title, style: VT.title.copyWith(fontWeight: FontWeight.w500, fontSize: 15.5), maxLines: 2, overflow: TextOverflow.ellipsis),
                if (subtitle != null) Text(subtitle!, style: VT.meta, maxLines: 2, overflow: TextOverflow.ellipsis),
              ])),
              if (trailing != null) ...[const SizedBox(width: 8), trailing!],
            ]),
          ),
        ),
      );
}

/// Round avatar (channel picture or initial).
class ViceAvatar extends StatelessWidget {
  const ViceAvatar({super.key, required this.name, this.url, this.size = 36});
  final String name;
  final String? url;
  final double size;
  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        clipBehavior: Clip.antiAlias,
        decoration: const BoxDecoration(color: VC.accent, shape: BoxShape.circle),
        alignment: Alignment.center,
        child: (url != null && url!.isNotEmpty)
            ? Image.network(url!, width: size, height: size, fit: BoxFit.cover, errorBuilder: (_, __, ___) => _init())
            : _init(),
      );
  Widget _init() => Text(name.isEmpty ? '?' : name.characters.first.toUpperCase(), style: TextStyle(color: VC.text, fontWeight: FontWeight.w700, fontSize: size * 0.42));
}

/// Full-width YouTube video card: 16:9 picture edge to edge, duration badge, progress bar, then avatar + title + meta + more button.
class ViceVideoCard extends StatelessWidget {
  const ViceVideoCard({super.key, required this.title, required this.meta, required this.thumb, this.duration, this.progress = 0, this.creator = '', this.avatarUrl, this.onTap, this.onLongPress, this.onMore, this.onCreator, this.thumbOverlay, this.thumbWrap});
  final Widget Function(Widget)? thumbWrap;
  final String title;
  final String meta;
  final String thumb;
  final String? duration;
  final double progress;
  final String creator;
  final String? avatarUrl;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final VoidCallback? onMore;
  final VoidCallback? onCreator;
  final Widget? thumbOverlay;
  @override
  Widget build(BuildContext context) => VicePress(
      scale: 0.975,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        onLongPress: onLongPress,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: (thumbWrap ?? (w) => w)(Stack(fit: StackFit.expand, children: [
              Image.network(thumb, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const ColoredBox(color: VC.surface2), loadingBuilder: (c, w, p) => p == null ? w : const ViceSkeleton()),
              if (thumbOverlay != null) thumbOverlay!,
              if (duration != null && duration!.isNotEmpty)
                Positioned(right: 8, bottom: 8, child: Container(padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2), decoration: BoxDecoration(color: const Color(0xCC000000), borderRadius: BorderRadius.circular(4)), child: Text(duration!, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)))),
              if (progress > 0) Positioned(left: 0, right: 0, bottom: 0, child: LinearProgressIndicator(value: progress.clamp(0.0, 1.0), minHeight: 3, backgroundColor: const Color(0x66000000), color: VC.accentHi)),
            ])),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 0, 14),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              GestureDetector(onTap: onCreator, child: ViceAvatar(name: creator, url: avatarUrl)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: VT.title, maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 3),
                Text(meta, style: VT.meta, maxLines: 1, overflow: TextOverflow.ellipsis),
              ])),
              if (onMore != null) ViceIconBtn(icon: Icons.more_vert_rounded, onTap: onMore!, color: VC.text, size: 20) else const SizedBox(width: 12),
            ]),
          ),
        ]),
      ));
}

/// Pulsing grey placeholder (skeleton loading). Uses the ticker only for the pulse, never to move content.
class ViceSkeleton extends StatefulWidget {
  const ViceSkeleton({super.key, this.height, this.radius = 0});
  final double? height;
  final double radius;
  @override
  State<ViceSkeleton> createState() => _ViceSkeletonState();
}

class _ViceSkeletonState extends State<ViceSkeleton> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1100))..repeat(reverse: true);
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: _c,
        builder: (_, __) => Container(height: widget.height, decoration: BoxDecoration(color: Color.lerp(VC.surface, VC.surface3, _c.value), borderRadius: BorderRadius.circular(widget.radius))),
      );
}

/// A skeleton list that looks like the video feed.
class ViceFeedSkeleton extends StatelessWidget {
  const ViceFeedSkeleton({super.key, this.count = 3});
  final int count;
  @override
  Widget build(BuildContext context) => Column(children: [
        for (var i = 0; i < count; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Column(children: [
              const AspectRatio(aspectRatio: 16 / 9, child: ViceSkeleton()),
              Padding(padding: const EdgeInsets.fromLTRB(12, 10, 12, 0), child: Row(children: [
                Container(width: 36, height: 36, decoration: const BoxDecoration(color: VC.surface2, shape: BoxShape.circle)),
                const SizedBox(width: 12),
                const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [ViceSkeleton(height: 14, radius: 4), SizedBox(height: 8), SizedBox(width: 160, child: ViceSkeleton(height: 11, radius: 4))])),
              ])),
            ]),
          ),
      ]);
}

/// Bottom sheet in the Vice look (drag handle, rounded top, drag-to-dismiss comes from the sheet itself).
Future<T?> viceSheet<T>(BuildContext context, {required WidgetBuilder builder, bool scroll = false}) => showModalBottomSheet<T>(
      context: context,
      isScrollControlled: scroll,
      backgroundColor: VC.surface,
      barrierColor: const Color(0x99000000),
      showDragHandle: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(18))),
      builder: (c) => SafeArea(child: builder(c)),
    );

/// One row of a YouTube long-press menu.
class ViceMenuItem {
  const ViceMenuItem(this.icon, this.label, this.onTap);
  final IconData icon;
  final String label;
  final VoidCallback onTap;
}

Future<void> viceMenu(BuildContext context, {String? title, required List<ViceMenuItem> items}) => viceSheet<void>(
      context,
      builder: (c) => Column(mainAxisSize: MainAxisSize.min, children: [
        if (title != null) Padding(padding: const EdgeInsets.fromLTRB(20, 0, 20, 8), child: Align(alignment: Alignment.centerLeft, child: Text(title, style: VT.meta, maxLines: 1, overflow: TextOverflow.ellipsis))),
        for (final it in items) ViceTile(title: it.label, leading: Icon(it.icon, color: VC.text), onTap: () { Navigator.pop(c); it.onTap(); }),
        const SizedBox(height: 6),
      ]),
    );

/// Small toast bar (snackbar) in Vice colours, with optional UNDO.
void viceToast(BuildContext context, String text, {String? action, VoidCallback? onAction}) {
  final m = ScaffoldMessenger.maybeOf(context);
  m?.hideCurrentSnackBar();
  m?.showSnackBar(SnackBar(
    behavior: SnackBarBehavior.floating,
    margin: const EdgeInsets.fromLTRB(12, 0, 12, VC.barHeight + 20),
    backgroundColor: VC.surface3,
    content: Text(text, style: const TextStyle(color: VC.text, fontSize: 14)),
    action: action == null ? null : SnackBarAction(label: action, textColor: Colors.white, onPressed: onAction ?? () {}),
    duration: const Duration(seconds: 4),
  ));
}


/// Press feedback: the child shrinks a little while a finger is on it and springs back on release. Uses a raw pointer
/// listener (does not touch taps or scrolling) and one implicit transform, so nothing underneath is rebuilt.
class VicePress extends StatefulWidget {
  const VicePress({super.key, required this.child, this.scale = 0.96});
  final Widget child;
  final double scale;
  @override
  State<VicePress> createState() => _VicePressState();
}

class _VicePressState extends State<VicePress> {
  bool _down = false;
  void _set(bool v) {
    if (_down != v && mounted) setState(() => _down = v);
  }

  @override
  Widget build(BuildContext context) => Listener(
        onPointerDown: (_) => _set(true),
        onPointerUp: (_) => _set(false),
        onPointerCancel: (_) => _set(false),
        child: AnimatedScale(
          scale: _down ? widget.scale : 1.0,
          duration: Duration(milliseconds: _down ? 90 : 260),
          curve: _down ? Curves.easeOut : Curves.elasticOut,
          child: widget.child,
        ),
      );
}
