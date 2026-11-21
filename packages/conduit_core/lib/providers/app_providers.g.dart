// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Tracks the set of chat IDs that have an active background task running.
///
/// Updated via `chat:active` socket events emitted by the backend when a
/// chat processing task starts (`active: true`) or completes (`active: false`).

@ProviderFor(ActiveChatIds)
final activeChatIdsProvider = ActiveChatIdsProvider._();

/// Tracks the set of chat IDs that have an active background task running.
///
/// Updated via `chat:active` socket events emitted by the backend when a
/// chat processing task starts (`active: true`) or completes (`active: false`).
final class ActiveChatIdsProvider
    extends $NotifierProvider<ActiveChatIds, Set<String>> {
  /// Tracks the set of chat IDs that have an active background task running.
  ///
  /// Updated via `chat:active` socket events emitted by the backend when a
  /// chat processing task starts (`active: true`) or completes (`active: false`).
  ActiveChatIdsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeChatIdsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeChatIdsHash();

  @$internal
  @override
  ActiveChatIds create() => ActiveChatIds();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Set<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Set<String>>(value),
    );
  }
}

String _$activeChatIdsHash() => r'0517a34e0849faee86df42d1e17c30df3d4591bc';

/// Tracks the set of chat IDs that have an active background task running.
///
/// Updated via `chat:active` socket events emitted by the backend when a
/// chat processing task starts (`active: true`) or completes (`active: false`).

abstract class _$ActiveChatIds extends $Notifier<Set<String>> {
  Set<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Set<String>, Set<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Set<String>, Set<String>>,
              Set<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Keeps global chat task state and generated titles synchronized.
///
/// OpenWebUI's sidebar both bulk-fetches active chats on load and listens for
/// `chat:active` events for any chat. This provider mirrors that: it
/// bulk-fetches on cold open + socket reconnect (`setAll`) and registers a
/// GLOBAL chat handler so generations started by other sessions/devices light
/// up the sidebar spinner and `chat:title` events update durable list state.

@ProviderFor(ActiveChatsSync)
final activeChatsSyncProvider = ActiveChatsSyncProvider._();

/// Keeps global chat task state and generated titles synchronized.
///
/// OpenWebUI's sidebar both bulk-fetches active chats on load and listens for
/// `chat:active` events for any chat. This provider mirrors that: it
/// bulk-fetches on cold open + socket reconnect (`setAll`) and registers a
/// GLOBAL chat handler so generations started by other sessions/devices light
/// up the sidebar spinner and `chat:title` events update durable list state.
final class ActiveChatsSyncProvider
    extends $NotifierProvider<ActiveChatsSync, void> {
  /// Keeps global chat task state and generated titles synchronized.
  ///
  /// OpenWebUI's sidebar both bulk-fetches active chats on load and listens for
  /// `chat:active` events for any chat. This provider mirrors that: it
  /// bulk-fetches on cold open + socket reconnect (`setAll`) and registers a
  /// GLOBAL chat handler so generations started by other sessions/devices light
  /// up the sidebar spinner and `chat:title` events update durable list state.
  ActiveChatsSyncProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeChatsSyncProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeChatsSyncHash();

  @$internal
  @override
  ActiveChatsSync create() => ActiveChatsSync();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$activeChatsSyncHash() => r'9c95866ca8166542ea8b76ef73026fa12cd01d29';

/// Keeps global chat task state and generated titles synchronized.
///
/// OpenWebUI's sidebar both bulk-fetches active chats on load and listens for
/// `chat:active` events for any chat. This provider mirrors that: it
/// bulk-fetches on cold open + socket reconnect (`setAll`) and registers a
/// GLOBAL chat handler so generations started by other sessions/devices light
/// up the sidebar spinner and `chat:title` events update durable list state.

abstract class _$ActiveChatsSync extends $Notifier<void> {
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

@ProviderFor(_ConversationListPageTick)
final _conversationListPageTickProvider = _ConversationListPageTickProvider._();

final class _ConversationListPageTickProvider
    extends $NotifierProvider<_ConversationListPageTick, int> {
  _ConversationListPageTickProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'_conversationListPageTickProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$_conversationListPageTickHash();

  @$internal
  @override
  _ConversationListPageTick create() => _ConversationListPageTick();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$_conversationListPageTickHash() =>
    r'1d6cc5f0170dc0d9357371af20357357884896fa';

abstract class _$ConversationListPageTick extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(Conversations)
final conversationsProvider = ConversationsProvider._();

final class ConversationsProvider
    extends $AsyncNotifierProvider<Conversations, List<Conversation>> {
  ConversationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'conversationsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$conversationsHash();

  @$internal
  @override
  Conversations create() => Conversations();
}

String _$conversationsHash() => r'92aff28db2b7e3b02f45d72b5046c688b9417ee1';

abstract class _$Conversations extends $AsyncNotifier<List<Conversation>> {
  FutureOr<List<Conversation>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<Conversation>>, List<Conversation>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Conversation>>, List<Conversation>>,
              AsyncValue<List<Conversation>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Whether the current chat session is temporary (not persisted to server).
///
/// When true, conversations use `local:{socketId}` IDs and skip all
/// server persistence. Resets on app restart unless the user has
/// `temporaryChatByDefault` enabled in settings, or the server enforces
/// temporary chats ([temporaryChatEnforcedProvider]).

@ProviderFor(TemporaryChatEnabled)
final temporaryChatEnabledProvider = TemporaryChatEnabledProvider._();

/// Whether the current chat session is temporary (not persisted to server).
///
/// When true, conversations use `local:{socketId}` IDs and skip all
/// server persistence. Resets on app restart unless the user has
/// `temporaryChatByDefault` enabled in settings, or the server enforces
/// temporary chats ([temporaryChatEnforcedProvider]).
final class TemporaryChatEnabledProvider
    extends $NotifierProvider<TemporaryChatEnabled, bool> {
  /// Whether the current chat session is temporary (not persisted to server).
  ///
  /// When true, conversations use `local:{socketId}` IDs and skip all
  /// server persistence. Resets on app restart unless the user has
  /// `temporaryChatByDefault` enabled in settings, or the server enforces
  /// temporary chats ([temporaryChatEnforcedProvider]).
  TemporaryChatEnabledProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'temporaryChatEnabledProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$temporaryChatEnabledHash();

  @$internal
  @override
  TemporaryChatEnabled create() => TemporaryChatEnabled();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$temporaryChatEnabledHash() =>
    r'd0e596ee831be9f90f46b54be9ecc195c42d2a8f';

/// Whether the current chat session is temporary (not persisted to server).
///
/// When true, conversations use `local:{socketId}` IDs and skip all
/// server persistence. Resets on app restart unless the user has
/// `temporaryChatByDefault` enabled in settings, or the server enforces
/// temporary chats ([temporaryChatEnforcedProvider]).

abstract class _$TemporaryChatEnabled extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(currentUser)
final currentUserProvider = CurrentUserProvider._();

final class CurrentUserProvider
    extends $FunctionalProvider<AsyncValue<User?>, User?, FutureOr<User?>>
    with $FutureModifier<User?>, $FutureProvider<User?> {
  CurrentUserProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentUserProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentUserHash();

  @$internal
  @override
  $FutureProviderElement<User?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<User?> create(Ref ref) {
    return currentUser(ref);
  }
}

String _$currentUserHash() => r'608b4b87ceea7e9255efb93dfca7d5d8d5cf645e';

@ProviderFor(_LastUserRefresh)
final _lastUserRefreshProvider = _LastUserRefreshProvider._();

final class _LastUserRefreshProvider
    extends $NotifierProvider<_LastUserRefresh, DateTime?> {
  _LastUserRefreshProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'_lastUserRefreshProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$_lastUserRefreshHash();

  @$internal
  @override
  _LastUserRefresh create() => _LastUserRefresh();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime?>(value),
    );
  }
}

String _$_lastUserRefreshHash() => r'4b1905cd06dcb83bf1887d9aea898272404b3db3';

abstract class _$LastUserRefresh extends $Notifier<DateTime?> {
  DateTime? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DateTime?, DateTime?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DateTime?, DateTime?>,
              DateTime?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Tracks a pending folder ID for the next new conversation.
///
/// When a user starts a new chat from within a folder context menu,
/// this provider holds the folder ID so that the conversation is
/// automatically placed in that folder upon creation.

@ProviderFor(PendingFolderId)
final pendingFolderIdProvider = PendingFolderIdProvider._();

/// Tracks a pending folder ID for the next new conversation.
///
/// When a user starts a new chat from within a folder context menu,
/// this provider holds the folder ID so that the conversation is
/// automatically placed in that folder upon creation.
final class PendingFolderIdProvider
    extends $NotifierProvider<PendingFolderId, String?> {
  /// Tracks a pending folder ID for the next new conversation.
  ///
  /// When a user starts a new chat from within a folder context menu,
  /// this provider holds the folder ID so that the conversation is
  /// automatically placed in that folder upon creation.
  PendingFolderIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pendingFolderIdProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pendingFolderIdHash();

  @$internal
  @override
  PendingFolderId create() => PendingFolderId();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$pendingFolderIdHash() => r'8b6ea104bd36b606ba05d157b8ae351bd0cfd9fd';

/// Tracks a pending folder ID for the next new conversation.
///
/// When a user starts a new chat from within a folder context menu,
/// this provider holds the folder ID so that the conversation is
/// automatically placed in that folder upon creation.

abstract class _$PendingFolderId extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// The folder whose draft could not use its saved default models because none
/// of them is available on this server any more. The folder page tells the user
/// once, then clears it; the saved list itself is never edited by this.

@ProviderFor(FolderDraftModelNotice)
final folderDraftModelNoticeProvider = FolderDraftModelNoticeProvider._();

/// The folder whose draft could not use its saved default models because none
/// of them is available on this server any more. The folder page tells the user
/// once, then clears it; the saved list itself is never edited by this.
final class FolderDraftModelNoticeProvider
    extends $NotifierProvider<FolderDraftModelNotice, String?> {
  /// The folder whose draft could not use its saved default models because none
  /// of them is available on this server any more. The folder page tells the user
  /// once, then clears it; the saved list itself is never edited by this.
  FolderDraftModelNoticeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'folderDraftModelNoticeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$folderDraftModelNoticeHash();

  @$internal
  @override
  FolderDraftModelNotice create() => FolderDraftModelNotice();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$folderDraftModelNoticeHash() =>
    r'58bd6765484a0ac9be469b3009a17debc4cf53b0';

/// The folder whose draft could not use its saved default models because none
/// of them is available on this server any more. The folder page tells the user
/// once, then clears it; the saved list itself is never edited by this.

abstract class _$FolderDraftModelNotice extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(FolderDraftComparison)
final folderDraftComparisonProvider = FolderDraftComparisonProvider._();

final class FolderDraftComparisonProvider
    extends
        $NotifierProvider<
          FolderDraftComparison,
          FolderDraftComparisonSelection?
        > {
  FolderDraftComparisonProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'folderDraftComparisonProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$folderDraftComparisonHash();

  @$internal
  @override
  FolderDraftComparison create() => FolderDraftComparison();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FolderDraftComparisonSelection? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FolderDraftComparisonSelection?>(
        value,
      ),
    );
  }
}

String _$folderDraftComparisonHash() =>
    r'686d9c750ef32d1ae562f65d4cfa4b620e421778';

abstract class _$FolderDraftComparison
    extends $Notifier<FolderDraftComparisonSelection?> {
  FolderDraftComparisonSelection? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              FolderDraftComparisonSelection?,
              FolderDraftComparisonSelection?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                FolderDraftComparisonSelection?,
                FolderDraftComparisonSelection?
              >,
              FolderDraftComparisonSelection?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// The folder whose draft could not start the comparison its saved default
/// models describe, so it starts on the first available model instead. The
/// folder page tells the user once, then clears it; the saved list is never
/// edited by this.

@ProviderFor(FolderDraftComparisonNotice)
final folderDraftComparisonNoticeProvider =
    FolderDraftComparisonNoticeProvider._();

/// The folder whose draft could not start the comparison its saved default
/// models describe, so it starts on the first available model instead. The
/// folder page tells the user once, then clears it; the saved list is never
/// edited by this.
final class FolderDraftComparisonNoticeProvider
    extends $NotifierProvider<FolderDraftComparisonNotice, String?> {
  /// The folder whose draft could not start the comparison its saved default
  /// models describe, so it starts on the first available model instead. The
  /// folder page tells the user once, then clears it; the saved list is never
  /// edited by this.
  FolderDraftComparisonNoticeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'folderDraftComparisonNoticeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$folderDraftComparisonNoticeHash();

  @$internal
  @override
  FolderDraftComparisonNotice create() => FolderDraftComparisonNotice();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$folderDraftComparisonNoticeHash() =>
    r'38f8886cff002c1f9aea6acccfb1c49b847c354f';

/// The folder whose draft could not start the comparison its saved default
/// models describe, so it starts on the first available model instead. The
/// folder page tells the user once, then clears it; the saved list is never
/// edited by this.

abstract class _$FolderDraftComparisonNotice extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Whether the draft a default-model restore was started for is still the one
/// that should receive it.
///
/// [restoreDefaultModel] sets this just before it starts a fresh
/// [defaultModelProvider] resolution, and the resolution reads it once as it
/// begins. Every checkpoint after one of the resolution's own awaits then
/// consults that captured guard, so a restore that started for one folder draft
/// cannot apply the user's default to another draft, chat or account. It is
/// null for restores with no draft owner, which behave as before.

@ProviderFor(DefaultModelRestoreGuard)
final defaultModelRestoreGuardProvider = DefaultModelRestoreGuardProvider._();

/// Whether the draft a default-model restore was started for is still the one
/// that should receive it.
///
/// [restoreDefaultModel] sets this just before it starts a fresh
/// [defaultModelProvider] resolution, and the resolution reads it once as it
/// begins. Every checkpoint after one of the resolution's own awaits then
/// consults that captured guard, so a restore that started for one folder draft
/// cannot apply the user's default to another draft, chat or account. It is
/// null for restores with no draft owner, which behave as before.
final class DefaultModelRestoreGuardProvider
    extends $NotifierProvider<DefaultModelRestoreGuard, bool Function()?> {
  /// Whether the draft a default-model restore was started for is still the one
  /// that should receive it.
  ///
  /// [restoreDefaultModel] sets this just before it starts a fresh
  /// [defaultModelProvider] resolution, and the resolution reads it once as it
  /// begins. Every checkpoint after one of the resolution's own awaits then
  /// consults that captured guard, so a restore that started for one folder draft
  /// cannot apply the user's default to another draft, chat or account. It is
  /// null for restores with no draft owner, which behave as before.
  DefaultModelRestoreGuardProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'defaultModelRestoreGuardProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$defaultModelRestoreGuardHash();

  @$internal
  @override
  DefaultModelRestoreGuard create() => DefaultModelRestoreGuard();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool Function()? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool Function()?>(value),
    );
  }
}

String _$defaultModelRestoreGuardHash() =>
    r'78f2e346b0cd17d2ef603fd612082f844e4cca6b';

/// Whether the draft a default-model restore was started for is still the one
/// that should receive it.
///
/// [restoreDefaultModel] sets this just before it starts a fresh
/// [defaultModelProvider] resolution, and the resolution reads it once as it
/// begins. Every checkpoint after one of the resolution's own awaits then
/// consults that captured guard, so a restore that started for one folder draft
/// cannot apply the user's default to another draft, chat or account. It is
/// null for restores with no draft owner, which behave as before.

abstract class _$DefaultModelRestoreGuard extends $Notifier<bool Function()?> {
  bool Function()? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool Function()?, bool Function()?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool Function()?, bool Function()?>,
              bool Function()?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(IsManualModelSelection)
final isManualModelSelectionProvider = IsManualModelSelectionProvider._();

final class IsManualModelSelectionProvider
    extends $NotifierProvider<IsManualModelSelection, bool> {
  IsManualModelSelectionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isManualModelSelectionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isManualModelSelectionHash();

  @$internal
  @override
  IsManualModelSelection create() => IsManualModelSelection();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isManualModelSelectionHash() =>
    r'30ee46aa8e1cc71f2d69bdce6a614fc357a4fdfd';

abstract class _$IsManualModelSelection extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(Models)
final modelsProvider = ModelsProvider._();

final class ModelsProvider extends $AsyncNotifierProvider<Models, List<Model>> {
  ModelsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'modelsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$modelsHash();

  @$internal
  @override
  Models create() => Models();
}

String _$modelsHash() => r'dece261c10c12a5abc433f494b23c68eca2006d6';

abstract class _$Models extends $AsyncNotifier<List<Model>> {
  FutureOr<List<Model>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Model>>, List<Model>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Model>>, List<Model>>,
              AsyncValue<List<Model>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(SelectedModel)
final selectedModelProvider = SelectedModelProvider._();

final class SelectedModelProvider
    extends $NotifierProvider<SelectedModel, Model?> {
  SelectedModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedModelHash();

  @$internal
  @override
  SelectedModel create() => SelectedModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Model? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Model?>(value),
    );
  }
}

String _$selectedModelHash() => r'04517945f01e766ec7e641980d37851163c15ecd';

abstract class _$SelectedModel extends $Notifier<Model?> {
  Model? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Model?, Model?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Model?, Model?>,
              Model?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(SearchQuery)
final searchQueryProvider = SearchQueryProvider._();

final class SearchQueryProvider extends $NotifierProvider<SearchQuery, String> {
  SearchQueryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchQueryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchQueryHash();

  @$internal
  @override
  SearchQuery create() => SearchQuery();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$searchQueryHash() => r'46cb72fe65ea9a360473e3a615ec5dfdb1131128';

abstract class _$SearchQuery extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(serverSearch)
final serverSearchProvider = ServerSearchFamily._();

final class ServerSearchProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Conversation>>,
          List<Conversation>,
          FutureOr<List<Conversation>>
        >
    with
        $FutureModifier<List<Conversation>>,
        $FutureProvider<List<Conversation>> {
  ServerSearchProvider._({
    required ServerSearchFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'serverSearchProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$serverSearchHash();

  @override
  String toString() {
    return r'serverSearchProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Conversation>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Conversation>> create(Ref ref) {
    final argument = this.argument as String;
    return serverSearch(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ServerSearchProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$serverSearchHash() => r'eacd503b81bf20964c207febd76e3de506347449';

final class ServerSearchFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Conversation>>, String> {
  ServerSearchFamily._()
    : super(
        retry: null,
        name: r'serverSearchProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ServerSearchProvider call(String query) =>
      ServerSearchProvider._(argument: query, from: this);

  @override
  String toString() => r'serverSearchProvider';
}

@ProviderFor(serverConfigs)
final serverConfigsProvider = ServerConfigsProvider._();

final class ServerConfigsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ServerConfig>>,
          List<ServerConfig>,
          FutureOr<List<ServerConfig>>
        >
    with
        $FutureModifier<List<ServerConfig>>,
        $FutureProvider<List<ServerConfig>> {
  ServerConfigsProvider._()
    : super(
        from: null,
        argument: null,
        retry: _doNotRetryServerConfigRead,
        name: r'serverConfigsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serverConfigsHash();

  @$internal
  @override
  $FutureProviderElement<List<ServerConfig>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ServerConfig>> create(Ref ref) {
    return serverConfigs(ref);
  }
}

String _$serverConfigsHash() => r'4ebd013c8718fb8f46f14f3e498d02474de6ff7c';

@ProviderFor(activeServer)
final activeServerProvider = ActiveServerProvider._();

final class ActiveServerProvider
    extends
        $FunctionalProvider<
          AsyncValue<ServerConfig?>,
          ServerConfig?,
          FutureOr<ServerConfig?>
        >
    with $FutureModifier<ServerConfig?>, $FutureProvider<ServerConfig?> {
  ActiveServerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeServerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeServerHash();

  @$internal
  @override
  $FutureProviderElement<ServerConfig?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ServerConfig?> create(Ref ref) {
    return activeServer(ref);
  }
}

String _$activeServerHash() => r'73be74afb24b4bb08d03f6b366c70657b88177ce';

@ProviderFor(BackendConfigNotifier)
final backendConfigProvider = BackendConfigNotifierProvider._();

final class BackendConfigNotifierProvider
    extends $AsyncNotifierProvider<BackendConfigNotifier, BackendConfig?> {
  BackendConfigNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'backendConfigProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backendConfigNotifierHash();

  @$internal
  @override
  BackendConfigNotifier create() => BackendConfigNotifier();
}

String _$backendConfigNotifierHash() =>
    r'445158aa5c24cc339c12d825f3fd3b7e968ea902';

abstract class _$BackendConfigNotifier extends $AsyncNotifier<BackendConfig?> {
  FutureOr<BackendConfig?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<BackendConfig?>, BackendConfig?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<BackendConfig?>, BackendConfig?>,
              AsyncValue<BackendConfig?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Fail-closed process/restart fence for an incomplete logout.
///
/// A failed Keychain/preferences rewrite must not let an ApiService rebuild
/// from a still-unsanitized ServerConfig, reattach its Cookie header, or let
/// bootstrap restore a surviving bearer/credential. The marker remains set
/// until cleanup or a durable session commit establishes a new owner.

@ProviderFor(IncompleteLogoutFence)
final incompleteLogoutFenceProvider = IncompleteLogoutFenceProvider._();

/// Fail-closed process/restart fence for an incomplete logout.
///
/// A failed Keychain/preferences rewrite must not let an ApiService rebuild
/// from a still-unsanitized ServerConfig, reattach its Cookie header, or let
/// bootstrap restore a surviving bearer/credential. The marker remains set
/// until cleanup or a durable session commit establishes a new owner.
final class IncompleteLogoutFenceProvider
    extends $NotifierProvider<IncompleteLogoutFence, bool> {
  /// Fail-closed process/restart fence for an incomplete logout.
  ///
  /// A failed Keychain/preferences rewrite must not let an ApiService rebuild
  /// from a still-unsanitized ServerConfig, reattach its Cookie header, or let
  /// bootstrap restore a surviving bearer/credential. The marker remains set
  /// until cleanup or a durable session commit establishes a new owner.
  IncompleteLogoutFenceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'incompleteLogoutFenceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$incompleteLogoutFenceHash();

  @$internal
  @override
  IncompleteLogoutFence create() => IncompleteLogoutFence();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$incompleteLogoutFenceHash() =>
    r'a240641bada1811f65fd6fb5e5c8457603148717';

/// Fail-closed process/restart fence for an incomplete logout.
///
/// A failed Keychain/preferences rewrite must not let an ApiService rebuild
/// from a still-unsanitized ServerConfig, reattach its Cookie header, or let
/// bootstrap restore a surviving bearer/credential. The marker remains set
/// until cleanup or a durable session commit establishes a new owner.

abstract class _$IncompleteLogoutFence extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(SocketServiceManager)
final socketServiceManagerProvider = SocketServiceManagerProvider._();

final class SocketServiceManagerProvider
    extends $AsyncNotifierProvider<SocketServiceManager, SocketService?> {
  SocketServiceManagerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'socketServiceManagerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$socketServiceManagerHash();

  @$internal
  @override
  SocketServiceManager create() => SocketServiceManager();
}

String _$socketServiceManagerHash() =>
    r'c751938155346c025eefb5b19663b96b06573bd0';

abstract class _$SocketServiceManager extends $AsyncNotifier<SocketService?> {
  FutureOr<SocketService?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<SocketService?>, SocketService?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<SocketService?>, SocketService?>,
              AsyncValue<SocketService?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(ReviewerMode)
final reviewerModeProvider = ReviewerModeProvider._();

final class ReviewerModeProvider extends $NotifierProvider<ReviewerMode, bool> {
  ReviewerModeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reviewerModeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reviewerModeHash();

  @$internal
  @override
  ReviewerMode create() => ReviewerMode();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$reviewerModeHash() => r'a5296588d07e823f0028928ec1b49c57d8b419a2';

abstract class _$ReviewerMode extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(userSettings)
final userSettingsProvider = UserSettingsProvider._();

final class UserSettingsProvider
    extends
        $FunctionalProvider<
          AsyncValue<UserSettings>,
          UserSettings,
          FutureOr<UserSettings>
        >
    with $FutureModifier<UserSettings>, $FutureProvider<UserSettings> {
  UserSettingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userSettingsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userSettingsHash();

  @$internal
  @override
  $FutureProviderElement<UserSettings> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<UserSettings> create(Ref ref) {
    return userSettings(ref);
  }
}

String _$userSettingsHash() => r'18e61130d4f5e8ed8da6ac898f84d9f3c885dd82';

@ProviderFor(PersonalizationSettings)
final personalizationSettingsProvider = PersonalizationSettingsProvider._();

final class PersonalizationSettingsProvider
    extends
        $AsyncNotifierProvider<PersonalizationSettings, ServerUserSettings> {
  PersonalizationSettingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'personalizationSettingsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$personalizationSettingsHash();

  @$internal
  @override
  PersonalizationSettings create() => PersonalizationSettings();
}

String _$personalizationSettingsHash() =>
    r'948deff67141c150b31efcd5bd6427c5d4c099ff';

abstract class _$PersonalizationSettings
    extends $AsyncNotifier<ServerUserSettings> {
  FutureOr<ServerUserSettings> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<ServerUserSettings>, ServerUserSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ServerUserSettings>, ServerUserSettings>,
              AsyncValue<ServerUserSettings>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(UserMemories)
final userMemoriesProvider = UserMemoriesProvider._();

final class UserMemoriesProvider
    extends $AsyncNotifierProvider<UserMemories, List<ServerMemory>> {
  UserMemoriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userMemoriesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userMemoriesHash();

  @$internal
  @override
  UserMemories create() => UserMemories();
}

String _$userMemoriesHash() => r'03c6499b656eab3d565b2dce6303cffd30f76830';

abstract class _$UserMemories extends $AsyncNotifier<List<ServerMemory>> {
  FutureOr<List<ServerMemory>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<ServerMemory>>, List<ServerMemory>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<ServerMemory>>, List<ServerMemory>>,
              AsyncValue<List<ServerMemory>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(AccountProfile)
final accountProfileProvider = AccountProfileProvider._();

final class AccountProfileProvider
    extends $AsyncNotifierProvider<AccountProfile, AccountMetadata?> {
  AccountProfileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountProfileProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountProfileHash();

  @$internal
  @override
  AccountProfile create() => AccountProfile();
}

String _$accountProfileHash() => r'6ed7e02b3427aa2495bc70525966de543a919f36';

abstract class _$AccountProfile extends $AsyncNotifier<AccountMetadata?> {
  FutureOr<AccountMetadata?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<AccountMetadata?>, AccountMetadata?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AccountMetadata?>, AccountMetadata?>,
              AsyncValue<AccountMetadata?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(serverAboutInfo)
final serverAboutInfoProvider = ServerAboutInfoProvider._();

final class ServerAboutInfoProvider
    extends
        $FunctionalProvider<
          AsyncValue<ServerAboutInfo?>,
          ServerAboutInfo?,
          FutureOr<ServerAboutInfo?>
        >
    with $FutureModifier<ServerAboutInfo?>, $FutureProvider<ServerAboutInfo?> {
  ServerAboutInfoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serverAboutInfoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serverAboutInfoHash();

  @$internal
  @override
  $FutureProviderElement<ServerAboutInfo?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ServerAboutInfo?> create(Ref ref) {
    return serverAboutInfo(ref);
  }
}

String _$serverAboutInfoHash() => r'3b060d8783e62d170407daef102685c61ae3b814';

@ProviderFor(Folders)
final foldersProvider = FoldersProvider._();

final class FoldersProvider
    extends $AsyncNotifierProvider<Folders, List<Folder>> {
  FoldersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'foldersProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$foldersHash();

  @$internal
  @override
  Folders create() => Folders();
}

String _$foldersHash() => r'74d44f30836e93165e640f22006eefaed28f0df5';

abstract class _$Folders extends $AsyncNotifier<List<Folder>> {
  FutureOr<List<Folder>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Folder>>, List<Folder>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Folder>>, List<Folder>>,
              AsyncValue<List<Folder>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(UserFiles)
final userFilesProvider = UserFilesProvider._();

final class UserFilesProvider
    extends $AsyncNotifierProvider<UserFiles, List<FileInfo>> {
  UserFilesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userFilesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userFilesHash();

  @$internal
  @override
  UserFiles create() => UserFiles();
}

String _$userFilesHash() => r'eaf0bf81b1ab8dd90b1f7d9cd6296a69a0df0180';

abstract class _$UserFiles extends $AsyncNotifier<List<FileInfo>> {
  FutureOr<List<FileInfo>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<FileInfo>>, List<FileInfo>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<FileInfo>>, List<FileInfo>>,
              AsyncValue<List<FileInfo>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(searchUserFiles)
final searchUserFilesProvider = SearchUserFilesFamily._();

final class SearchUserFilesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<FileInfo>>,
          List<FileInfo>,
          FutureOr<List<FileInfo>>
        >
    with $FutureModifier<List<FileInfo>>, $FutureProvider<List<FileInfo>> {
  SearchUserFilesProvider._({
    required SearchUserFilesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'searchUserFilesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$searchUserFilesHash();

  @override
  String toString() {
    return r'searchUserFilesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<FileInfo>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<FileInfo>> create(Ref ref) {
    final argument = this.argument as String;
    return searchUserFiles(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SearchUserFilesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$searchUserFilesHash() => r'b2bef96b9352bb53e9ec6f2474105cac4be1ae35';

final class SearchUserFilesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<FileInfo>>, String> {
  SearchUserFilesFamily._()
    : super(
        retry: null,
        name: r'searchUserFilesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SearchUserFilesProvider call(String query) =>
      SearchUserFilesProvider._(argument: query, from: this);

  @override
  String toString() => r'searchUserFilesProvider';
}

@ProviderFor(fileContent)
final fileContentProvider = FileContentFamily._();

final class FileContentProvider
    extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  FileContentProvider._({
    required FileContentFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'fileContentProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$fileContentHash();

  @override
  String toString() {
    return r'fileContentProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    final argument = this.argument as String;
    return fileContent(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FileContentProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$fileContentHash() => r'e6f453749f625cf6ce02ef3d15f59dfd76b7b987';

final class FileContentFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<String>, String> {
  FileContentFamily._()
    : super(
        retry: null,
        name: r'fileContentProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FileContentProvider call(String fileId) =>
      FileContentProvider._(argument: fileId, from: this);

  @override
  String toString() => r'fileContentProvider';
}

@ProviderFor(KnowledgeBases)
final knowledgeBasesProvider = KnowledgeBasesProvider._();

final class KnowledgeBasesProvider
    extends $AsyncNotifierProvider<KnowledgeBases, List<KnowledgeBase>> {
  KnowledgeBasesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'knowledgeBasesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$knowledgeBasesHash();

  @$internal
  @override
  KnowledgeBases create() => KnowledgeBases();
}

String _$knowledgeBasesHash() => r'4bcd60361adc815cdc9e76007f0f2ff88bebc5f6';

abstract class _$KnowledgeBases extends $AsyncNotifier<List<KnowledgeBase>> {
  FutureOr<List<KnowledgeBase>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<KnowledgeBase>>, List<KnowledgeBase>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<KnowledgeBase>>, List<KnowledgeBase>>,
              AsyncValue<List<KnowledgeBase>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(knowledgeBaseItems)
final knowledgeBaseItemsProvider = KnowledgeBaseItemsFamily._();

final class KnowledgeBaseItemsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<KnowledgeBaseItem>>,
          List<KnowledgeBaseItem>,
          FutureOr<List<KnowledgeBaseItem>>
        >
    with
        $FutureModifier<List<KnowledgeBaseItem>>,
        $FutureProvider<List<KnowledgeBaseItem>> {
  KnowledgeBaseItemsProvider._({
    required KnowledgeBaseItemsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'knowledgeBaseItemsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$knowledgeBaseItemsHash();

  @override
  String toString() {
    return r'knowledgeBaseItemsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<KnowledgeBaseItem>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<KnowledgeBaseItem>> create(Ref ref) {
    final argument = this.argument as String;
    return knowledgeBaseItems(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is KnowledgeBaseItemsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$knowledgeBaseItemsHash() =>
    r'a78e8b6d6ea0b7a2e39b4db11ae3d259b588b171';

final class KnowledgeBaseItemsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<KnowledgeBaseItem>>, String> {
  KnowledgeBaseItemsFamily._()
    : super(
        retry: null,
        name: r'knowledgeBaseItemsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  KnowledgeBaseItemsProvider call(String kbId) =>
      KnowledgeBaseItemsProvider._(argument: kbId, from: this);

  @override
  String toString() => r'knowledgeBaseItemsProvider';
}

@ProviderFor(availableVoices)
final availableVoicesProvider = AvailableVoicesProvider._();

final class AvailableVoicesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<String>>,
          List<String>,
          FutureOr<List<String>>
        >
    with $FutureModifier<List<String>>, $FutureProvider<List<String>> {
  AvailableVoicesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'availableVoicesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$availableVoicesHash();

  @$internal
  @override
  $FutureProviderElement<List<String>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<String>> create(Ref ref) {
    return availableVoices(ref);
  }
}

String _$availableVoicesHash() => r'90f7ced8b252b470cc2edacfa21103232009e354';

@ProviderFor(imageModels)
final imageModelsProvider = ImageModelsProvider._();

final class ImageModelsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Map<String, dynamic>>>,
          List<Map<String, dynamic>>,
          FutureOr<List<Map<String, dynamic>>>
        >
    with
        $FutureModifier<List<Map<String, dynamic>>>,
        $FutureProvider<List<Map<String, dynamic>>> {
  ImageModelsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'imageModelsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$imageModelsHash();

  @$internal
  @override
  $FutureProviderElement<List<Map<String, dynamic>>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Map<String, dynamic>>> create(Ref ref) {
    return imageModels(ref);
  }
}

String _$imageModelsHash() => r'9695fec8f6f2a0bc6b2b9506451d123ced977986';

@ProviderFor(loadConversation)
final loadConversationProvider = LoadConversationFamily._();

final class LoadConversationProvider
    extends
        $FunctionalProvider<
          AsyncValue<Conversation>,
          Conversation,
          FutureOr<Conversation>
        >
    with $FutureModifier<Conversation>, $FutureProvider<Conversation> {
  LoadConversationProvider._({
    required LoadConversationFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'loadConversationProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$loadConversationHash();

  @override
  String toString() {
    return r'loadConversationProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Conversation> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Conversation> create(Ref ref) {
    final argument = this.argument as String;
    return loadConversation(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is LoadConversationProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$loadConversationHash() => r'7914a1f4f36514a42ee396727c5c91cba4a90e51';

final class LoadConversationFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Conversation>, String> {
  LoadConversationFamily._()
    : super(
        retry: null,
        name: r'loadConversationProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  LoadConversationProvider call(String conversationId) =>
      LoadConversationProvider._(argument: conversationId, from: this);

  @override
  String toString() => r'loadConversationProvider';
}

@ProviderFor(defaultModel)
final defaultModelProvider = DefaultModelProvider._();

final class DefaultModelProvider
    extends $FunctionalProvider<AsyncValue<Model?>, Model?, FutureOr<Model?>>
    with $FutureModifier<Model?>, $FutureProvider<Model?> {
  DefaultModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'defaultModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$defaultModelHash();

  @$internal
  @override
  $FutureProviderElement<Model?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Model?> create(Ref ref) {
    return defaultModel(ref);
  }
}

String _$defaultModelHash() => r'3d672300e98c5dbba320987bef66327ff1d0d275';

@ProviderFor(conversationSuggestions)
final conversationSuggestionsProvider = ConversationSuggestionsProvider._();

final class ConversationSuggestionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<String>>,
          List<String>,
          FutureOr<List<String>>
        >
    with $FutureModifier<List<String>>, $FutureProvider<List<String>> {
  ConversationSuggestionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'conversationSuggestionsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$conversationSuggestionsHash();

  @$internal
  @override
  $FutureProviderElement<List<String>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<String>> create(Ref ref) {
    return conversationSuggestions(ref);
  }
}

String _$conversationSuggestionsHash() =>
    r'618e710c687bdb837653a1ed53b7c066eee98388';

@ProviderFor(userPermissions)
final userPermissionsProvider = UserPermissionsProvider._();

final class UserPermissionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, dynamic>>,
          Map<String, dynamic>,
          FutureOr<Map<String, dynamic>>
        >
    with
        $FutureModifier<Map<String, dynamic>>,
        $FutureProvider<Map<String, dynamic>> {
  UserPermissionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: _doNotRetryUserPermissionsRead,
        name: r'userPermissionsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userPermissionsHash();

  @$internal
  @override
  $FutureProviderElement<Map<String, dynamic>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Map<String, dynamic>> create(Ref ref) {
    return userPermissions(ref);
  }
}

String _$userPermissionsHash() => r'c0923e52a6b8b560ad83912620e30095f4febe2e';
