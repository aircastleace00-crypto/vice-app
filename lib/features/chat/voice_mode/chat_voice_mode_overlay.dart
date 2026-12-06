import 'dart:io' show Platform;
import 'dart:math' as math;
import 'dart:ui' as ui;


import 'package:conduit/shared/widgets/platform_ui/platform_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/theme/theme_extensions.dart';
import '../../../shared/utils/adaptive_glass.dart';
import '../../../shared/utils/ui_utils.dart';
import 'chat_voice_mode_controller.dart';
import 'voice_mode_error_text.dart';

class ChatVoiceModeOverlay extends ConsumerWidget {
  const ChatVoiceModeOverlay({super.key, required this.bottomOffset});

  final double bottomOffset;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(
      chatVoiceModeControllerProvider.select((call) => call.noticeCount),
      (previous, next) {
        final notice = ref.read(chatVoiceModeControllerProvider).notice;
        if (next > (previous ?? 0) && notice != null) {
          final l10n = AppLocalizations.of(context)!;
          UiUtils.showMessage(context, voiceModeNoticeText(l10n, notice));
        }
      },
    );
    final snapshot = ref.watch(chatVoiceModeControllerProvider);
    if (!snapshot.isActive && snapshot.phase != ChatVoiceModePhase.error) {
      return const Positioned.fill(
        child: IgnorePointer(child: SizedBox.shrink()),
      );
    }

    if (!snapshot.isCollapsed) {
      return Positioned.fill(
        child: _FullScreenVoice(
          key: const ValueKey('voice-mode-fullscreen'),
          snapshot: snapshot,
        ),
      );
    }

    final bottom = bottomOffset + Spacing.sm;
    return Positioned(
      left: Spacing.inputPadding,
      right: Spacing.inputPadding,
      bottom: bottom,
      child: AnimatedSize(
        key: const ValueKey('voice-mode-surface-size'),
        duration: context.motionDuration(const Duration(milliseconds: 180)),
        curve: Curves.easeOutCubic,
        alignment: Alignment.bottomCenter,
        clipBehavior: Clip.none,
        child: AnimatedSwitcher(
          key: const ValueKey('voice-mode-surface-switcher'),
          duration: context.motionDuration(AnimationDuration.microInteraction),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          layoutBuilder: (currentChild, previousChildren) {
            return Stack(
              alignment: Alignment.bottomCenter,
              children: <Widget>[...previousChildren, ?currentChild],
            );
          },
          transitionBuilder: (child, animation) {
            if (context.reduceMotion) {
              return child;
            }
            final scale = Tween<double>(begin: 0.98, end: 1).animate(
              CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
                reverseCurve: Curves.easeInCubic,
              ),
            );
            return FadeTransition(
              opacity: animation,
              child: ScaleTransition(
                scale: scale,
                alignment: Alignment.bottomCenter,
                child: child,
              ),
            );
          },
          child: snapshot.isCollapsed
              ? _CollapsedVoicePill(
                  key: const ValueKey('voice-mode-collapsed'),
                  snapshot: snapshot,
                )
              : _ExpandedVoicePanel(
                  key: const ValueKey('voice-mode-expanded'),
                  snapshot: snapshot,
                ),
        ),
      ),
    );
  }
}

class _ExpandedVoicePanel extends ConsumerWidget {
  const _ExpandedVoicePanel({super.key, required this.snapshot});

  final ChatVoiceModeSnapshot snapshot;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.conduitTheme;
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(chatVoiceModeControllerProvider.notifier);

    return DecoratedBox(
      key: const ValueKey('voice-overlay-expanded'),
      decoration: BoxDecoration(
        color: theme.cardBackground.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.cardBorder),
        boxShadow: ConduitShadows.messageBubble(context),
      ),
      child: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _StatusDot(snapshot: snapshot),
                const SizedBox(width: Spacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _phaseLabel(l10n, snapshot),
                        style: AppTypography.labelStyle.copyWith(
                          color: theme.textPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        _formatElapsed(snapshot.elapsed),
                        style: AppTypography.small.copyWith(
                          color: theme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                _AdaptiveVoiceAction(
                  tooltip: l10n.voiceCallMinimize,
                  onPressed: controller.collapse,
                  icon: Platform.isIOS
                      ? CupertinoIcons.chevron_down
                      : Icons.keyboard_arrow_down_rounded,
                  compact: true,
                ),
              ],
            ),
            const SizedBox(height: Spacing.sm),
            _VoiceText(snapshot: snapshot),
            if (snapshot.errorMessage != null) ...[
              const SizedBox(height: Spacing.xs),
              Text(
                voiceModeErrorText(
                      l10n,
                      kind: snapshot.errorKind,
                      message: snapshot.errorMessage,
                    ) ??
                    snapshot.errorMessage!,
                style: AppTypography.small.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            const SizedBox(height: Spacing.md),
            Row(
              children: [
                _CircleAction(
                  tooltip: snapshot.isMuted ? l10n.unmute : l10n.mute,
                  icon: snapshot.isMuted
                      ? (Platform.isIOS
                            ? CupertinoIcons.mic_slash_fill
                            : Icons.mic_off_rounded)
                      : (Platform.isIOS
                            ? CupertinoIcons.mic_fill
                            : Icons.mic_rounded),
                  onPressed: controller.toggleMute,
                ),
                const SizedBox(width: Spacing.sm),
                _CircleAction(
                  tooltip: snapshot.isSpeakerphoneEnabled
                      ? l10n.voiceCallSpeakerOff
                      : l10n.voiceCallSpeakerOn,
                  icon: snapshot.isSpeakerphoneEnabled
                      ? (Platform.isIOS
                            ? CupertinoIcons.speaker_3_fill
                            : Icons.volume_up_rounded)
                      : (Platform.isIOS
                            ? CupertinoIcons.speaker_1
                            : Icons.volume_down_rounded),
                  onPressed: controller.toggleSpeakerphone,
                ),
                const SizedBox(width: Spacing.sm),
                _CircleAction(
                  tooltip: snapshot.canResume
                      ? l10n.voiceCallResume
                      : l10n.voiceCallPause,
                  icon: snapshot.canResume
                      ? (Platform.isIOS
                            ? CupertinoIcons.play_fill
                            : Icons.play_arrow_rounded)
                      : (Platform.isIOS
                            ? CupertinoIcons.pause_fill
                            : Icons.pause_rounded),
                  onPressed: snapshot.canResume
                      ? controller.resume
                      : (snapshot.canPause ? controller.pause : null),
                ),
                const Spacer(),
                _CircleAction(
                  tooltip: l10n.voiceCallEnd,
                  destructive: true,
                  icon: Platform.isIOS
                      ? CupertinoIcons.phone_down_fill
                      : Icons.call_end_rounded,
                  onPressed: controller.stop,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CollapsedVoicePill extends ConsumerWidget {
  const _CollapsedVoicePill({super.key, required this.snapshot});

  final ChatVoiceModeSnapshot snapshot;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.conduitTheme;
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(chatVoiceModeControllerProvider.notifier);

    return Align(
      key: const ValueKey('voice-overlay-collapsed'),
      alignment: Alignment.center,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 52),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: theme.cardBackground.withValues(alpha: 0.96),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: theme.cardBorder),
            boxShadow: ConduitShadows.messageBubble(context),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 10, 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _StatusDot(snapshot: snapshot, compact: true),
                const SizedBox(width: Spacing.sm),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 220),
                  child: Text(
                    _phaseLabel(l10n, snapshot),
                    style: AppTypography.labelStyle.copyWith(
                      color: theme.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: Spacing.sm),
                _AdaptiveVoiceAction(
                  tooltip: l10n.voiceCallExpand,
                  onPressed: controller.expand,
                  icon: Platform.isIOS
                      ? CupertinoIcons.chevron_up
                      : Icons.keyboard_arrow_up_rounded,
                  compact: true,
                ),
                const SizedBox(width: Spacing.xxs),
                _AdaptiveVoiceAction(
                  tooltip: l10n.voiceCallEnd,
                  onPressed: controller.stop,
                  icon: Platform.isIOS
                      ? CupertinoIcons.phone_down_fill
                      : Icons.call_end_rounded,
                  destructive: true,
                  compact: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusDot extends StatelessWidget {
  const _StatusDot({required this.snapshot, this.compact = false});

  final ChatVoiceModeSnapshot snapshot;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final color = switch (snapshot.phase) {
      ChatVoiceModePhase.listening => context.conduitTheme.success,
      ChatVoiceModePhase.speaking => context.conduitTheme.buttonPrimary,
      ChatVoiceModePhase.paused ||
      ChatVoiceModePhase.muted => context.conduitTheme.warning,
      ChatVoiceModePhase.error => Theme.of(context).colorScheme.error,
      _ => context.conduitTheme.textSecondary,
    };
    const baseSize = 14.0;
    const maxSize = 22.0;
    final intensityScale =
        1.0 +
        (snapshot.intensity.clamp(0, 10).toDouble() / 10.0) *
            (maxSize / baseSize - 1.0);
    final coreSize = compact ? 10.0 : baseSize;
    final envelopeSize = compact ? coreSize : maxSize;

    return SizedBox.square(
      key: const ValueKey('voice-status-dot'),
      dimension: envelopeSize,
      child: Center(
        child: Transform.scale(
          key: const ValueKey('voice-status-dot-scale'),
          scale: compact || context.reduceMotion ? 1 : intensityScale,
          child: SizedBox.square(
            dimension: coreSize,
            child: DecoratedBox(
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
          ),
        ),
      ),
    );
  }
}

class _VoiceText extends StatelessWidget {
  const _VoiceText({required this.snapshot});

  final ChatVoiceModeSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    if (snapshot.phase == ChatVoiceModePhase.speaking ||
        snapshot.phase == ChatVoiceModePhase.sending) {
      final spoken = snapshot.spokenResponse.trim();
      if (spoken.isEmpty) {
        return const SizedBox(height: 36);
      }
      return _KaraokeResponseBar(snapshot: snapshot);
    }

    final text = snapshot.transcript;
    if (text.trim().isEmpty) {
      return const SizedBox(height: 20);
    }

    return Text(
      text.trim(),
      style: AppTypography.bodyMediumStyle.copyWith(
        color: context.conduitTheme.textPrimary,
      ),
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class _KaraokeResponseBar extends StatelessWidget {
  const _KaraokeResponseBar({required this.snapshot});

  final ChatVoiceModeSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final theme = context.conduitTheme;
    final rawText = snapshot.spokenResponse;
    final text = rawText.trim();
    final leadingTrim = rawText.length - rawText.trimLeft().length;
    final adjustedStart = snapshot.spokenWordStart == null
        ? null
        : snapshot.spokenWordStart! - leadingTrim;
    final adjustedEnd = snapshot.spokenWordEnd == null
        ? null
        : snapshot.spokenWordEnd! - leadingTrim;
    final baseStyle = AppTypography.bodyMediumStyle.copyWith(
      color: theme.textPrimary.withValues(alpha: Alpha.strong),
      fontWeight: FontWeight.w500,
      height: 1.25,
    );
    final highlightStyle = baseStyle.copyWith(
      color: theme.buttonPrimaryText,
      backgroundColor: theme.buttonPrimary,
      fontWeight: FontWeight.w800,
    );

    return Semantics(
      label: text,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.surfaceContainerHighest.withValues(alpha: 0.78),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: theme.cardBorder.withValues(alpha: 0.75),
            width: BorderWidth.thin,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Spacing.sm,
            vertical: Spacing.xs,
          ),
          child: RichText(
            text: _karaokeTextSpan(
              text: text,
              baseStyle: baseStyle,
              highlightStyle: highlightStyle,
              start: adjustedStart,
              end: adjustedEnd,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textScaler: MediaQuery.textScalerOf(context),
          ),
        ),
      ),
    );
  }

  TextSpan _karaokeTextSpan({
    required String text,
    required TextStyle baseStyle,
    required TextStyle highlightStyle,
    required int? start,
    required int? end,
  }) {
    if (start == null ||
        end == null ||
        start < 0 ||
        end <= start ||
        start >= text.length) {
      return TextSpan(text: text, style: baseStyle);
    }

    final safeStart = start.clamp(0, text.length).toInt();
    final safeEnd = end.clamp(safeStart, text.length).toInt();
    return TextSpan(
      children: [
        if (safeStart > 0)
          TextSpan(text: text.substring(0, safeStart), style: baseStyle),
        TextSpan(
          text: text.substring(safeStart, safeEnd),
          style: highlightStyle,
        ),
        if (safeEnd < text.length)
          TextSpan(text: text.substring(safeEnd), style: baseStyle),
      ],
    );
  }
}

class _CircleAction extends StatelessWidget {
  const _CircleAction({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
    this.destructive = false,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback? onPressed;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    return _AdaptiveVoiceAction(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: icon,
      destructive: destructive,
    );
  }
}

class _AdaptiveVoiceAction extends StatelessWidget {
  const _AdaptiveVoiceAction({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
    this.destructive = false,
    this.compact = false,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback? onPressed;
  final bool destructive;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = context.conduitTheme;
    final usesOpaqueFallback = conduitUsesOpaqueGlassFallback();
    final size = compact ? TouchTarget.micro : TouchTarget.medium;
    final color = destructive ? Theme.of(context).colorScheme.error : null;
    final iconColor = onPressed == null
        ? theme.iconDisabled
        : destructive
        ? Theme.of(context).colorScheme.onError
        : theme.iconSecondary;

    return AdaptiveTooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        enabled: onPressed != null,
        label: tooltip,
        child: AdaptiveButton.child(
          onPressed: onPressed,
          enabled: onPressed != null,
          style: usesOpaqueFallback
              ? AdaptiveButtonStyle.filled
              : destructive
              ? AdaptiveButtonStyle.filled
              : AdaptiveButtonStyle.glass,
          color: destructive
              ? Theme.of(context).colorScheme.error
              : usesOpaqueFallback
              ? theme.surfaceContainerHighest
              : color,
          size: compact ? AdaptiveButtonSize.small : AdaptiveButtonSize.medium,
          minSize: Size(size, size),
          padding: EdgeInsets.zero,
          borderRadius: BorderRadius.circular(AppBorderRadius.circular),
          useSmoothRectangleBorder: false,
          child: Icon(
            icon,
            size: compact ? IconSize.sm : IconSize.medium,
            color: iconColor,
            semanticLabel: tooltip,
          ),
        ),
      ),
    );
  }
}

String _phaseLabel(AppLocalizations l10n, ChatVoiceModeSnapshot snapshot) {
  if (snapshot.isMuted) {
    return l10n.voiceCallMuted;
  }
  return switch (snapshot.phase) {
    ChatVoiceModePhase.idle => l10n.voiceCallReady,
    ChatVoiceModePhase.starting => l10n.voiceCallConnecting,
    ChatVoiceModePhase.listening => l10n.voiceCallListening,
    ChatVoiceModePhase.sending => l10n.voiceCallProcessing,
    ChatVoiceModePhase.speaking => l10n.voiceCallSpeaking,
    ChatVoiceModePhase.paused => l10n.voiceCallPaused,
    ChatVoiceModePhase.muted => l10n.voiceCallMuted,
    ChatVoiceModePhase.ending => l10n.voiceCallDisconnected,
    ChatVoiceModePhase.ended => l10n.voiceCallDisconnected,
    ChatVoiceModePhase.error => l10n.error,
  };
}

String _formatElapsed(Duration duration) {
  final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
  final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
  final hours = duration.inHours;
  if (hours > 0) {
    return '$hours:$minutes:$seconds';
  }
  return '$minutes:$seconds';
}


// ---------------------------------------------------------------------------
// Vice: full-screen voice mode (animated orb, live captions, karaoke reply).
// ---------------------------------------------------------------------------

class _FullScreenVoice extends ConsumerStatefulWidget {
  const _FullScreenVoice({super.key, required this.snapshot});

  final ChatVoiceModeSnapshot snapshot;

  @override
  ConsumerState<_FullScreenVoice> createState() => _FullScreenVoiceState();
}

class _FullScreenVoiceState extends ConsumerState<_FullScreenVoice>
    with SingleTickerProviderStateMixin {
  late final AnimationController _clock = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 12),
  )..repeat();
  final ScrollController _scroll = ScrollController();
  double _level = 0;

  @override
  void dispose() {
    _clock.dispose();
    _scroll.dispose();
    super.dispose();
  }

  double _targetAmplitude(ChatVoiceModeSnapshot s, double t) {
    final wave =
        (math.sin(t * math.pi * 2 * 9) + math.sin(t * math.pi * 2 * 14.3)) / 2;
    switch (s.phase) {
      case ChatVoiceModePhase.listening:
        return 0.12 + (s.intensity / 10.0) * 0.88;
      case ChatVoiceModePhase.speaking:
        return 0.38 + 0.3 * (wave * 0.5 + 0.5);
      case ChatVoiceModePhase.sending:
        return 0.22 + 0.08 * math.sin(t * math.pi * 2 * 5);
      case ChatVoiceModePhase.starting:
        return 0.15;
      default:
        return 0.06;
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.snapshot;
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(chatVoiceModeControllerProvider.notifier);
    final media = MediaQuery.of(context);
    final speaking =
        s.phase == ChatVoiceModePhase.speaking ||
        s.phase == ChatVoiceModePhase.sending;
    final showReply = speaking && s.spokenResponse.trim().isNotEmpty;

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF05060B), Color(0xFF0A0D1C), Color(0xFF05060B)],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
          child: Column(
            children: [
              Row(
                children: [
                  _FsButton(
                    icon: Platform.isIOS
                        ? CupertinoIcons.chevron_down
                        : Icons.keyboard_arrow_down_rounded,
                    onPressed: controller.collapse,
                    size: 40,
                    tooltip: l10n.voiceCallMinimize,
                  ),
                  const Spacer(),
                  Text(
                    _phaseLabel(l10n, s),
                    style: const TextStyle(
                      color: Color(0xB3FFFFFF),
                      fontSize: 15,
                      letterSpacing: 0.4,
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(width: 40),
                ],
              ),
              const SizedBox(height: 8),
              // Orb
              SizedBox(
                height: media.size.height * 0.30,
                child: AnimatedBuilder(
                  animation: _clock,
                  builder: (context, _) {
                    final t = _clock.value;
                    final target = _targetAmplitude(s, t);
                    _level += (target - _level) * 0.18;
                    return CustomPaint(
                      size: Size.infinite,
                      painter: _OrbPainter(
                        t: t,
                        amplitude: _level,
                        phase: s.phase,
                      ),
                    );
                  },
                ),
              ),
              // Captions
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: showReply
                      ? _FsReply(
                          key: const ValueKey('reply'),
                          snapshot: s,
                          scroll: _scroll,
                        )
                      : _FsUserCaption(
                          key: const ValueKey('user'),
                          text: s.transcript.trim(),
                          phase: s.phase,
                        ),
                ),
              ),
              if (s.errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    voiceModeErrorText(
                          l10n,
                          kind: s.errorKind,
                          message: s.errorMessage,
                        ) ??
                        s.errorMessage!,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFFFF8A80),
                      fontSize: 13,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
              // Controls
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _FsButton(
                    icon: s.isMuted
                        ? (Platform.isIOS
                              ? CupertinoIcons.mic_slash_fill
                              : Icons.mic_off_rounded)
                        : (Platform.isIOS
                              ? CupertinoIcons.mic_fill
                              : Icons.mic_rounded),
                    onPressed: controller.toggleMute,
                    tooltip: s.isMuted ? l10n.unmute : l10n.mute,
                    active: s.isMuted,
                  ),
                  _FsButton(
                    icon: s.canResume
                        ? (Platform.isIOS
                              ? CupertinoIcons.play_fill
                              : Icons.play_arrow_rounded)
                        : (Platform.isIOS
                              ? CupertinoIcons.pause_fill
                              : Icons.pause_rounded),
                    onPressed: s.canResume
                        ? controller.resume
                        : (s.canPause ? controller.pause : null),
                    tooltip: s.canResume
                        ? l10n.voiceCallResume
                        : l10n.voiceCallPause,
                  ),
                  _FsButton(
                    icon: s.isSpeakerphoneEnabled
                        ? (Platform.isIOS
                              ? CupertinoIcons.speaker_3_fill
                              : Icons.volume_up_rounded)
                        : (Platform.isIOS
                              ? CupertinoIcons.speaker_1
                              : Icons.volume_down_rounded),
                    onPressed: controller.toggleSpeakerphone,
                    tooltip: s.isSpeakerphoneEnabled
                        ? l10n.voiceCallSpeakerOff
                        : l10n.voiceCallSpeakerOn,
                  ),
                  _FsButton(
                    icon: Platform.isIOS
                        ? CupertinoIcons.xmark
                        : Icons.close_rounded,
                    onPressed: controller.stop,
                    tooltip: l10n.voiceCallEnd,
                    destructive: true,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FsButton extends StatelessWidget {
  const _FsButton({
    required this.icon,
    required this.onPressed,
    required this.tooltip,
    this.size = 58,
    this.active = false,
    this.destructive = false,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String tooltip;
  final double size;
  final bool active;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final bg = destructive
        ? const Color(0xFFE5484D)
        : (active ? const Color(0xFFFFFFFF) : const Color(0x1FFFFFFF));
    final fg = destructive
        ? const Color(0xFFFFFFFF)
        : (active ? const Color(0xFF0A0D1C) : const Color(0xFFFFFFFF));
    return Semantics(
      button: true,
      label: tooltip,
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
          child: Icon(icon, color: fg, size: size * 0.42),
        ),
      ),
    );
  }
}

class _FsUserCaption extends StatelessWidget {
  const _FsUserCaption({super.key, required this.text, required this.phase});

  final String text;
  final ChatVoiceModePhase phase;

  @override
  Widget build(BuildContext context) {
    if (text.isEmpty) {
      return const SizedBox.expand();
    }
    return Align(
      alignment: Alignment.topCenter,
      child: SingleChildScrollView(
        reverse: true,
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Color(0xE6FFFFFF),
            fontSize: 26,
            height: 1.3,
            fontWeight: FontWeight.w500,
            decoration: TextDecoration.none,
          ),
        ),
      ),
    );
  }
}

class _FsReply extends StatelessWidget {
  const _FsReply({super.key, required this.snapshot, required this.scroll});

  final ChatVoiceModeSnapshot snapshot;
  final ScrollController scroll;

  @override
  Widget build(BuildContext context) {
    final raw = snapshot.spokenResponse;
    final text = raw.trim();
    final lead = raw.length - raw.trimLeft().length;
    final start = snapshot.spokenWordStart == null
        ? null
        : (snapshot.spokenWordStart! - lead).clamp(0, text.length);
    final end = snapshot.spokenWordEnd == null
        ? null
        : (snapshot.spokenWordEnd! - lead).clamp(0, text.length);

    const spoken = TextStyle(
      color: Color(0xFFFFFFFF),
      fontSize: 24,
      height: 1.35,
      fontWeight: FontWeight.w600,
      decoration: TextDecoration.none,
    );
    const upcoming = TextStyle(
      color: Color(0x59FFFFFF),
      fontSize: 24,
      height: 1.35,
      fontWeight: FontWeight.w600,
      decoration: TextDecoration.none,
    );
    final current = spoken.copyWith(color: const Color(0xFFA5B4FC));

    final TextSpan span;
    if (start == null || end == null || end <= start) {
      span = TextSpan(text: text, style: spoken);
    } else {
      span = TextSpan(
        children: [
          TextSpan(text: text.substring(0, start), style: spoken),
          TextSpan(text: text.substring(start, end), style: current),
          TextSpan(text: text.substring(end), style: upcoming),
        ],
      );
    }

    if (start != null && text.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!scroll.hasClients) return;
        final max = scroll.position.maxScrollExtent;
        final target = max * (start / text.length);
        scroll.animateTo(
          target.clamp(0.0, max),
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      });
    }

    return SingleChildScrollView(
      controller: scroll,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: RichText(
          textAlign: TextAlign.center,
          text: span,
          textScaler: MediaQuery.textScalerOf(context),
        ),
      ),
    );
  }
}

class _OrbPainter extends CustomPainter {
  _OrbPainter({required this.t, required this.amplitude, required this.phase});

  final double t;
  final double amplitude;
  final ChatVoiceModePhase phase;

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final base = math.min(size.width, size.height) * 0.30;
    final r = base * (1 + amplitude * 0.38);
    final spin = t * math.pi * 2;

    void blob(Color color, double phaseShift, double dist, double radius) {
      final a = spin * (1 + phaseShift * 0.3) + phaseShift * 2.4;
      final o = Offset(
        c.dx + math.cos(a) * dist * (0.4 + amplitude * 0.6),
        c.dy + math.sin(a * 1.3) * dist * (0.4 + amplitude * 0.6),
      );
      final paint = Paint()
        ..shader = ui.Gradient.radial(o, radius, [
          color.withValues(alpha: 0.95),
          color.withValues(alpha: 0.0),
        ])
        ..blendMode = BlendMode.plus;
      canvas.drawCircle(o, radius, paint);
    }

    // Soft outer glow
    canvas.drawCircle(
      c,
      r * 1.9,
      Paint()
        ..shader = ui.Gradient.radial(c, r * 1.9, [
          const Color(0xFF6366F1).withValues(alpha: 0.30 + amplitude * 0.25),
          const Color(0x00000000),
        ]),
    );

    blob(const Color(0xFF4F46E5), 0.0, r * 0.55, r * 1.05);
    blob(const Color(0xFF22D3EE), 1.0, r * 0.65, r * 0.85);
    blob(const Color(0xFFA78BFA), 2.0, r * 0.60, r * 0.95);
    blob(const Color(0xFF38BDF8), 3.0, r * 0.45, r * 0.60);

    // Core highlight
    canvas.drawCircle(
      c,
      r * 0.55,
      Paint()
        ..shader = ui.Gradient.radial(c, r * 0.55, [
          const Color(0xFFFFFFFF).withValues(alpha: 0.35),
          const Color(0x00FFFFFF),
        ])
        ..blendMode = BlendMode.plus,
    );
  }

  @override
  bool shouldRepaint(covariant _OrbPainter old) => true;
}
