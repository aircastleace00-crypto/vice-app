// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_locks.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Fresh instance per database identity so locks never leak across servers.

@ProviderFor(chatLocks)
final chatLocksProvider = ChatLocksProvider._();

/// Fresh instance per database identity so locks never leak across servers.

final class ChatLocksProvider
    extends
        $FunctionalProvider<
          ConversationLocks,
          ConversationLocks,
          ConversationLocks
        >
    with $Provider<ConversationLocks> {
  /// Fresh instance per database identity so locks never leak across servers.
  ChatLocksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatLocksProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatLocksHash();

  @$internal
  @override
  $ProviderElement<ConversationLocks> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ConversationLocks create(Ref ref) {
    return chatLocks(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConversationLocks value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConversationLocks>(value),
    );
  }
}

String _$chatLocksHash() => r'15b7f6fe092f08d2fa9324093e54156d182c48cc';

/// Folder ops own a SEPARATE lock domain from chats (`OutboxDao.isFolderKind`):
/// [PushSync]/[OutboxDrainer] take this as their `folderLocks`. A distinct
/// instance from [chatLocksProvider] so a folder op never contends a chat op
/// (and vice versa). Also recreated per database identity.

@ProviderFor(folderLocks)
final folderLocksProvider = FolderLocksProvider._();

/// Folder ops own a SEPARATE lock domain from chats (`OutboxDao.isFolderKind`):
/// [PushSync]/[OutboxDrainer] take this as their `folderLocks`. A distinct
/// instance from [chatLocksProvider] so a folder op never contends a chat op
/// (and vice versa). Also recreated per database identity.

final class FolderLocksProvider
    extends $FunctionalProvider<FolderLocks, FolderLocks, FolderLocks>
    with $Provider<FolderLocks> {
  /// Folder ops own a SEPARATE lock domain from chats (`OutboxDao.isFolderKind`):
  /// [PushSync]/[OutboxDrainer] take this as their `folderLocks`. A distinct
  /// instance from [chatLocksProvider] so a folder op never contends a chat op
  /// (and vice versa). Also recreated per database identity.
  FolderLocksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'folderLocksProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$folderLocksHash();

  @$internal
  @override
  $ProviderElement<FolderLocks> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FolderLocks create(Ref ref) {
    return folderLocks(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FolderLocks value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FolderLocks>(value),
    );
  }
}

String _$folderLocksHash() => r'435998d36c922e0d544c63d4445419fd023d9f27';

/// Note ops own a SEPARATE lock domain from chats and folders
/// (`OutboxDao.isNoteKind`): the Phase 5 notes write path + push take this as
/// their `noteLocks`. A distinct [ChatLocks] instance so a note op never
/// contends a chat/folder op (and vice versa). Recreated per database identity
/// so locks never leak across servers. The per-key id is the NOTE id.

@ProviderFor(noteLocks)
final noteLocksProvider = NoteLocksProvider._();

/// Note ops own a SEPARATE lock domain from chats and folders
/// (`OutboxDao.isNoteKind`): the Phase 5 notes write path + push take this as
/// their `noteLocks`. A distinct [ChatLocks] instance so a note op never
/// contends a chat/folder op (and vice versa). Recreated per database identity
/// so locks never leak across servers. The per-key id is the NOTE id.

final class NoteLocksProvider
    extends $FunctionalProvider<NoteLocks, NoteLocks, NoteLocks>
    with $Provider<NoteLocks> {
  /// Note ops own a SEPARATE lock domain from chats and folders
  /// (`OutboxDao.isNoteKind`): the Phase 5 notes write path + push take this as
  /// their `noteLocks`. A distinct [ChatLocks] instance so a note op never
  /// contends a chat/folder op (and vice versa). Recreated per database identity
  /// so locks never leak across servers. The per-key id is the NOTE id.
  NoteLocksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noteLocksProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noteLocksHash();

  @$internal
  @override
  $ProviderElement<NoteLocks> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoteLocks create(Ref ref) {
    return noteLocks(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoteLocks value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoteLocks>(value),
    );
  }
}

String _$noteLocksHash() => r'7bfbe35ccbf54a4470bc995e6bab03d285deae2b';

/// Orders a rename the user makes and a title generated for them, so neither
/// overwrites the other while the first is still reaching the server. A
/// distinct domain from [chatLocksProvider], which guards the chat's rows and
/// is not held across a server request. One instance for the app, keyed by
/// server chat ids: a lock taken before the database changes still orders
/// the writes made after it.

@ProviderFor(chatTitleLocks)
final chatTitleLocksProvider = ChatTitleLocksProvider._();

/// Orders a rename the user makes and a title generated for them, so neither
/// overwrites the other while the first is still reaching the server. A
/// distinct domain from [chatLocksProvider], which guards the chat's rows and
/// is not held across a server request. One instance for the app, keyed by
/// server chat ids: a lock taken before the database changes still orders
/// the writes made after it.

final class ChatTitleLocksProvider
    extends $FunctionalProvider<ChatTitleLocks, ChatTitleLocks, ChatTitleLocks>
    with $Provider<ChatTitleLocks> {
  /// Orders a rename the user makes and a title generated for them, so neither
  /// overwrites the other while the first is still reaching the server. A
  /// distinct domain from [chatLocksProvider], which guards the chat's rows and
  /// is not held across a server request. One instance for the app, keyed by
  /// server chat ids: a lock taken before the database changes still orders
  /// the writes made after it.
  ChatTitleLocksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatTitleLocksProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatTitleLocksHash();

  @$internal
  @override
  $ProviderElement<ChatTitleLocks> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ChatTitleLocks create(Ref ref) {
    return chatTitleLocks(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChatTitleLocks value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChatTitleLocks>(value),
    );
  }
}

String _$chatTitleLocksHash() => r'e1aa9f0f9936684bd3144cf79158149f01020cfc';
