// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'channel_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Fetches and manages the list of all channels.

@ProviderFor(ChannelsList)
final channelsListProvider = ChannelsListProvider._();

/// Fetches and manages the list of all channels.
final class ChannelsListProvider
    extends $AsyncNotifierProvider<ChannelsList, List<Channel>> {
  /// Fetches and manages the list of all channels.
  ChannelsListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'channelsListProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$channelsListHash();

  @$internal
  @override
  ChannelsList create() => ChannelsList();
}

String _$channelsListHash() => r'9aa23ee0fb209d2570edc7611c97873d729852a2';

/// Fetches and manages the list of all channels.

abstract class _$ChannelsList extends $AsyncNotifier<List<Channel>> {
  FutureOr<List<Channel>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Channel>>, List<Channel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Channel>>, List<Channel>>,
              AsyncValue<List<Channel>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Tracks the currently active/viewed channel.

@ProviderFor(ActiveChannel)
final activeChannelProvider = ActiveChannelProvider._();

/// Tracks the currently active/viewed channel.
final class ActiveChannelProvider
    extends $NotifierProvider<ActiveChannel, Channel?> {
  /// Tracks the currently active/viewed channel.
  ActiveChannelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeChannelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeChannelHash();

  @$internal
  @override
  ActiveChannel create() => ActiveChannel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Channel? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Channel?>(value),
    );
  }
}

String _$activeChannelHash() => r'4fd9fe6b9ea6afe750f4fcec7e3b9678dd846763';

/// Tracks the currently active/viewed channel.

abstract class _$ActiveChannel extends $Notifier<Channel?> {
  Channel? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Channel?, Channel?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Channel?, Channel?>,
              Channel?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Fetches paginated messages for a channel using skip/limit
/// pagination.

@ProviderFor(ChannelMessages)
final channelMessagesProvider = ChannelMessagesFamily._();

/// Fetches paginated messages for a channel using skip/limit
/// pagination.
final class ChannelMessagesProvider
    extends $AsyncNotifierProvider<ChannelMessages, List<ChannelMessage>> {
  /// Fetches paginated messages for a channel using skip/limit
  /// pagination.
  ChannelMessagesProvider._({
    required ChannelMessagesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'channelMessagesProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$channelMessagesHash();

  @override
  String toString() {
    return r'channelMessagesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ChannelMessages create() => ChannelMessages();

  @override
  bool operator ==(Object other) {
    return other is ChannelMessagesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$channelMessagesHash() => r'fee56ae1258fd4639846bf6db60b243388527601';

/// Fetches paginated messages for a channel using skip/limit
/// pagination.

final class ChannelMessagesFamily extends $Family
    with
        $ClassFamilyOverride<
          ChannelMessages,
          AsyncValue<List<ChannelMessage>>,
          List<ChannelMessage>,
          FutureOr<List<ChannelMessage>>,
          String
        > {
  ChannelMessagesFamily._()
    : super(
        retry: null,
        name: r'channelMessagesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Fetches paginated messages for a channel using skip/limit
  /// pagination.

  ChannelMessagesProvider call(String channelId) =>
      ChannelMessagesProvider._(argument: channelId, from: this);

  @override
  String toString() => r'channelMessagesProvider';
}

/// Fetches paginated messages for a channel using skip/limit
/// pagination.

abstract class _$ChannelMessages extends $AsyncNotifier<List<ChannelMessage>> {
  late final _$args = ref.$arg as String;
  String get channelId => _$args;

  FutureOr<List<ChannelMessage>> build(String channelId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<ChannelMessage>>, List<ChannelMessage>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<ChannelMessage>>,
                List<ChannelMessage>
              >,
              AsyncValue<List<ChannelMessage>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// Tracks users currently typing in the active channel.
///
/// Maps user ID to display name. Entries are added when a
/// `typing` socket event arrives and removed after a timeout.

@ProviderFor(ChannelTypingUsers)
final channelTypingUsersProvider = ChannelTypingUsersProvider._();

/// Tracks users currently typing in the active channel.
///
/// Maps user ID to display name. Entries are added when a
/// `typing` socket event arrives and removed after a timeout.
final class ChannelTypingUsersProvider
    extends $NotifierProvider<ChannelTypingUsers, Map<String, String>> {
  /// Tracks users currently typing in the active channel.
  ///
  /// Maps user ID to display name. Entries are added when a
  /// `typing` socket event arrives and removed after a timeout.
  ChannelTypingUsersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'channelTypingUsersProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$channelTypingUsersHash();

  @$internal
  @override
  ChannelTypingUsers create() => ChannelTypingUsers();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, String>>(value),
    );
  }
}

String _$channelTypingUsersHash() =>
    r'41834804c13b61f0fe933f8ae964c40721b6afb8';

/// Tracks users currently typing in the active channel.
///
/// Maps user ID to display name. Entries are added when a
/// `typing` socket event arrives and removed after a timeout.

abstract class _$ChannelTypingUsers extends $Notifier<Map<String, String>> {
  Map<String, String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Map<String, String>, Map<String, String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Map<String, String>, Map<String, String>>,
              Map<String, String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Fetches thread replies for a parent message.

@ProviderFor(ThreadMessages)
final threadMessagesProvider = ThreadMessagesFamily._();

/// Fetches thread replies for a parent message.
final class ThreadMessagesProvider
    extends $AsyncNotifierProvider<ThreadMessages, List<ChannelMessage>> {
  /// Fetches thread replies for a parent message.
  ThreadMessagesProvider._({
    required ThreadMessagesFamily super.from,
    required (String, String) super.argument,
  }) : super(
         retry: null,
         name: r'threadMessagesProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$threadMessagesHash();

  @override
  String toString() {
    return r'threadMessagesProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  ThreadMessages create() => ThreadMessages();

  @override
  bool operator ==(Object other) {
    return other is ThreadMessagesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$threadMessagesHash() => r'c330c2d99d8663555f7f866093e640ee193affd5';

/// Fetches thread replies for a parent message.

final class ThreadMessagesFamily extends $Family
    with
        $ClassFamilyOverride<
          ThreadMessages,
          AsyncValue<List<ChannelMessage>>,
          List<ChannelMessage>,
          FutureOr<List<ChannelMessage>>,
          (String, String)
        > {
  ThreadMessagesFamily._()
    : super(
        retry: null,
        name: r'threadMessagesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Fetches thread replies for a parent message.

  ThreadMessagesProvider call(String channelId, String parentMessageId) =>
      ThreadMessagesProvider._(
        argument: (channelId, parentMessageId),
        from: this,
      );

  @override
  String toString() => r'threadMessagesProvider';
}

/// Fetches thread replies for a parent message.

abstract class _$ThreadMessages extends $AsyncNotifier<List<ChannelMessage>> {
  late final _$args = ref.$arg as (String, String);
  String get channelId => _$args.$1;
  String get parentMessageId => _$args.$2;

  FutureOr<List<ChannelMessage>> build(
    String channelId,
    String parentMessageId,
  );
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<ChannelMessage>>, List<ChannelMessage>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<ChannelMessage>>,
                List<ChannelMessage>
              >,
              AsyncValue<List<ChannelMessage>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args.$1, _$args.$2));
  }
}

/// Fetches member list for a channel (first page).

@ProviderFor(channelMembers)
final channelMembersProvider = ChannelMembersFamily._();

/// Fetches member list for a channel (first page).

final class ChannelMembersProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, dynamic>>,
          Map<String, dynamic>,
          FutureOr<Map<String, dynamic>>
        >
    with
        $FutureModifier<Map<String, dynamic>>,
        $FutureProvider<Map<String, dynamic>> {
  /// Fetches member list for a channel (first page).
  ChannelMembersProvider._({
    required ChannelMembersFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'channelMembersProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$channelMembersHash();

  @override
  String toString() {
    return r'channelMembersProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Map<String, dynamic>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Map<String, dynamic>> create(Ref ref) {
    final argument = this.argument as String;
    return channelMembers(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ChannelMembersProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$channelMembersHash() => r'42729d4acc3773858a56a904d895cef146a5412a';

/// Fetches member list for a channel (first page).

final class ChannelMembersFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Map<String, dynamic>>, String> {
  ChannelMembersFamily._()
    : super(
        retry: null,
        name: r'channelMembersProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Fetches member list for a channel (first page).

  ChannelMembersProvider call(String channelId) =>
      ChannelMembersProvider._(argument: channelId, from: this);

  @override
  String toString() => r'channelMembersProvider';
}
