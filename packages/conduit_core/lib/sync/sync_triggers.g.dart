// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_triggers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Pull triggers ONLY (CDT-RFC-001 §7.6). Installed by being `ref.watch`ed
/// from the startup listener block in `app_startup_providers.dart`.
///
/// The pause checkpoint lives in the chat feature (inversion step E3) to
/// avoid a core/sync -> features/chat import. Manual pull-to-refresh,
/// post-mutation, and post-stream pulls are NOT wired here — they arrive via
/// the rewritten `refreshConversationsCache` (inversion C4) and the
/// streaming seam (E2), funneling into the same debounced `requestPull`.

@ProviderFor(SyncTriggers)
final syncTriggersProvider = SyncTriggersProvider._();

/// Pull triggers ONLY (CDT-RFC-001 §7.6). Installed by being `ref.watch`ed
/// from the startup listener block in `app_startup_providers.dart`.
///
/// The pause checkpoint lives in the chat feature (inversion step E3) to
/// avoid a core/sync -> features/chat import. Manual pull-to-refresh,
/// post-mutation, and post-stream pulls are NOT wired here — they arrive via
/// the rewritten `refreshConversationsCache` (inversion C4) and the
/// streaming seam (E2), funneling into the same debounced `requestPull`.
final class SyncTriggersProvider extends $NotifierProvider<SyncTriggers, void> {
  /// Pull triggers ONLY (CDT-RFC-001 §7.6). Installed by being `ref.watch`ed
  /// from the startup listener block in `app_startup_providers.dart`.
  ///
  /// The pause checkpoint lives in the chat feature (inversion step E3) to
  /// avoid a core/sync -> features/chat import. Manual pull-to-refresh,
  /// post-mutation, and post-stream pulls are NOT wired here — they arrive via
  /// the rewritten `refreshConversationsCache` (inversion C4) and the
  /// streaming seam (E2), funneling into the same debounced `requestPull`.
  SyncTriggersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncTriggersProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncTriggersHash();

  @$internal
  @override
  SyncTriggers create() => SyncTriggers();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$syncTriggersHash() => r'bfd34921916a1ece5cd83f7d361275b9e1374b6b';

/// Pull triggers ONLY (CDT-RFC-001 §7.6). Installed by being `ref.watch`ed
/// from the startup listener block in `app_startup_providers.dart`.
///
/// The pause checkpoint lives in the chat feature (inversion step E3) to
/// avoid a core/sync -> features/chat import. Manual pull-to-refresh,
/// post-mutation, and post-stream pulls are NOT wired here — they arrive via
/// the rewritten `refreshConversationsCache` (inversion C4) and the
/// streaming seam (E2), funneling into the same debounced `requestPull`.

abstract class _$SyncTriggers extends $Notifier<void> {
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
