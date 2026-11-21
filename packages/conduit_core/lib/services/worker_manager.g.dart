// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'worker_manager.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Keep a single [WorkerManager] alive across the app.

@ProviderFor(WorkerManagerNotifier)
final workerManagerProvider = WorkerManagerNotifierProvider._();

/// Keep a single [WorkerManager] alive across the app.
final class WorkerManagerNotifierProvider
    extends $NotifierProvider<WorkerManagerNotifier, WorkerManager> {
  /// Keep a single [WorkerManager] alive across the app.
  WorkerManagerNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'workerManagerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$workerManagerNotifierHash();

  @$internal
  @override
  WorkerManagerNotifier create() => WorkerManagerNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WorkerManager value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WorkerManager>(value),
    );
  }
}

String _$workerManagerNotifierHash() =>
    r'0032b7aade5da2dd1fb753f333dcc45c9bf8a9bf';

/// Keep a single [WorkerManager] alive across the app.

abstract class _$WorkerManagerNotifier extends $Notifier<WorkerManager> {
  WorkerManager build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<WorkerManager, WorkerManager>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<WorkerManager, WorkerManager>,
              WorkerManager,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
