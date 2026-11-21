// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'channel_socket_handler.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Manages socket event subscriptions for real-time channel updates.
///
/// Call [subscribe] when entering a channel view and [unsubscribe]
/// when leaving. Incoming events are dispatched to the appropriate
/// [ChannelMessages] notifier.

@ProviderFor(ChannelSocketHandler)
final channelSocketHandlerProvider = ChannelSocketHandlerProvider._();

/// Manages socket event subscriptions for real-time channel updates.
///
/// Call [subscribe] when entering a channel view and [unsubscribe]
/// when leaving. Incoming events are dispatched to the appropriate
/// [ChannelMessages] notifier.
final class ChannelSocketHandlerProvider
    extends $NotifierProvider<ChannelSocketHandler, void> {
  /// Manages socket event subscriptions for real-time channel updates.
  ///
  /// Call [subscribe] when entering a channel view and [unsubscribe]
  /// when leaving. Incoming events are dispatched to the appropriate
  /// [ChannelMessages] notifier.
  ChannelSocketHandlerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'channelSocketHandlerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$channelSocketHandlerHash();

  @$internal
  @override
  ChannelSocketHandler create() => ChannelSocketHandler();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$channelSocketHandlerHash() =>
    r'3886d68dcf45259dd6b3ea7962245a13eb9ccf12';

/// Manages socket event subscriptions for real-time channel updates.
///
/// Call [subscribe] when entering a channel view and [unsubscribe]
/// when leaving. Incoming events are dispatched to the appropriate
/// [ChannelMessages] notifier.

abstract class _$ChannelSocketHandler extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
