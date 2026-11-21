// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'channel_app_replies.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// App replies that only the signed-in user sees, keyed by
/// [AppChannelReplyEvent.key], for the channel [channelId] itself
/// ([parentId] null) or for its thread [parentId].
///
/// Mirrors Open WebUI's Messages.svelte: replies arrive over `events:app` or
/// as the answer to a button press, are never stored, and are dropped when the
/// view that shows them goes away, so this provider is not kept alive.

@ProviderFor(ChannelAppReplies)
final channelAppRepliesProvider = ChannelAppRepliesFamily._();

/// App replies that only the signed-in user sees, keyed by
/// [AppChannelReplyEvent.key], for the channel [channelId] itself
/// ([parentId] null) or for its thread [parentId].
///
/// Mirrors Open WebUI's Messages.svelte: replies arrive over `events:app` or
/// as the answer to a button press, are never stored, and are dropped when the
/// view that shows them goes away, so this provider is not kept alive.
final class ChannelAppRepliesProvider
    extends
        $NotifierProvider<
          ChannelAppReplies,
          Map<String, AppChannelReplyEvent>
        > {
  /// App replies that only the signed-in user sees, keyed by
  /// [AppChannelReplyEvent.key], for the channel [channelId] itself
  /// ([parentId] null) or for its thread [parentId].
  ///
  /// Mirrors Open WebUI's Messages.svelte: replies arrive over `events:app` or
  /// as the answer to a button press, are never stored, and are dropped when the
  /// view that shows them goes away, so this provider is not kept alive.
  ChannelAppRepliesProvider._({
    required ChannelAppRepliesFamily super.from,
    required (String, String?) super.argument,
  }) : super(
         retry: null,
         name: r'channelAppRepliesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$channelAppRepliesHash();

  @override
  String toString() {
    return r'channelAppRepliesProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  ChannelAppReplies create() => ChannelAppReplies();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, AppChannelReplyEvent> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, AppChannelReplyEvent>>(
        value,
      ),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ChannelAppRepliesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$channelAppRepliesHash() => r'2c5569ffd5ddc63ae511fdc3aa40748b26c16522';

/// App replies that only the signed-in user sees, keyed by
/// [AppChannelReplyEvent.key], for the channel [channelId] itself
/// ([parentId] null) or for its thread [parentId].
///
/// Mirrors Open WebUI's Messages.svelte: replies arrive over `events:app` or
/// as the answer to a button press, are never stored, and are dropped when the
/// view that shows them goes away, so this provider is not kept alive.

final class ChannelAppRepliesFamily extends $Family
    with
        $ClassFamilyOverride<
          ChannelAppReplies,
          Map<String, AppChannelReplyEvent>,
          Map<String, AppChannelReplyEvent>,
          Map<String, AppChannelReplyEvent>,
          (String, String?)
        > {
  ChannelAppRepliesFamily._()
    : super(
        retry: null,
        name: r'channelAppRepliesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// App replies that only the signed-in user sees, keyed by
  /// [AppChannelReplyEvent.key], for the channel [channelId] itself
  /// ([parentId] null) or for its thread [parentId].
  ///
  /// Mirrors Open WebUI's Messages.svelte: replies arrive over `events:app` or
  /// as the answer to a button press, are never stored, and are dropped when the
  /// view that shows them goes away, so this provider is not kept alive.

  ChannelAppRepliesProvider call(String channelId, String? parentId) =>
      ChannelAppRepliesProvider._(argument: (channelId, parentId), from: this);

  @override
  String toString() => r'channelAppRepliesProvider';
}

/// App replies that only the signed-in user sees, keyed by
/// [AppChannelReplyEvent.key], for the channel [channelId] itself
/// ([parentId] null) or for its thread [parentId].
///
/// Mirrors Open WebUI's Messages.svelte: replies arrive over `events:app` or
/// as the answer to a button press, are never stored, and are dropped when the
/// view that shows them goes away, so this provider is not kept alive.

abstract class _$ChannelAppReplies
    extends $Notifier<Map<String, AppChannelReplyEvent>> {
  late final _$args = ref.$arg as (String, String?);
  String get channelId => _$args.$1;
  String? get parentId => _$args.$2;

  Map<String, AppChannelReplyEvent> build(String channelId, String? parentId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              Map<String, AppChannelReplyEvent>,
              Map<String, AppChannelReplyEvent>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                Map<String, AppChannelReplyEvent>,
                Map<String, AppChannelReplyEvent>
              >,
              Map<String, AppChannelReplyEvent>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args.$1, _$args.$2));
  }
}
