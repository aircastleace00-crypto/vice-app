// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'remap_route_sync_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Wiring C: consumes [SyncEngine.remapEvents] and swaps the open route / active
/// chat id IN PLACE when a `local:<uuid>` is remapped to a server id (§7.3).
///
/// Mechanism is a STATE swap, NOT a go_router redirect: the chat route builds a
/// const page with no id in the URL, so the active-chat id lives entirely in
/// [activeConversationProvider]. Swapping it in place avoids any stale-route
/// window or visible rebuild (NON-NEGOTIABLE 6) — the message-list content is
/// unchanged, and the DB rows were already repointed inside the remap tx, so
/// the DB-watch re-binds under the new id.
///
/// Installed by being `ref.watch`ed from the startup listener block (alongside
/// `syncTriggersProvider`).

@ProviderFor(remapRouteSync)
final remapRouteSyncProvider = RemapRouteSyncProvider._();

/// Wiring C: consumes [SyncEngine.remapEvents] and swaps the open route / active
/// chat id IN PLACE when a `local:<uuid>` is remapped to a server id (§7.3).
///
/// Mechanism is a STATE swap, NOT a go_router redirect: the chat route builds a
/// const page with no id in the URL, so the active-chat id lives entirely in
/// [activeConversationProvider]. Swapping it in place avoids any stale-route
/// window or visible rebuild (NON-NEGOTIABLE 6) — the message-list content is
/// unchanged, and the DB rows were already repointed inside the remap tx, so
/// the DB-watch re-binds under the new id.
///
/// Installed by being `ref.watch`ed from the startup listener block (alongside
/// `syncTriggersProvider`).

final class RemapRouteSyncProvider extends $FunctionalProvider<void, void, void>
    with $Provider<void> {
  /// Wiring C: consumes [SyncEngine.remapEvents] and swaps the open route / active
  /// chat id IN PLACE when a `local:<uuid>` is remapped to a server id (§7.3).
  ///
  /// Mechanism is a STATE swap, NOT a go_router redirect: the chat route builds a
  /// const page with no id in the URL, so the active-chat id lives entirely in
  /// [activeConversationProvider]. Swapping it in place avoids any stale-route
  /// window or visible rebuild (NON-NEGOTIABLE 6) — the message-list content is
  /// unchanged, and the DB rows were already repointed inside the remap tx, so
  /// the DB-watch re-binds under the new id.
  ///
  /// Installed by being `ref.watch`ed from the startup listener block (alongside
  /// `syncTriggersProvider`).
  RemapRouteSyncProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'remapRouteSyncProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$remapRouteSyncHash();

  @$internal
  @override
  $ProviderElement<void> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  void create(Ref ref) {
    return remapRouteSync(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$remapRouteSyncHash() => r'a0a9e5f09511a9284ae0ded3c703b4fc376542a6';
