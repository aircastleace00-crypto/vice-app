// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'direct_connection_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(directHttpClientPool)
final directHttpClientPoolProvider = DirectHttpClientPoolProvider._();

final class DirectHttpClientPoolProvider
    extends
        $FunctionalProvider<
          DirectHttpClientPool,
          DirectHttpClientPool,
          DirectHttpClientPool
        >
    with $Provider<DirectHttpClientPool> {
  DirectHttpClientPoolProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'directHttpClientPoolProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$directHttpClientPoolHash();

  @$internal
  @override
  $ProviderElement<DirectHttpClientPool> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DirectHttpClientPool create(Ref ref) {
    return directHttpClientPool(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DirectHttpClientPool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DirectHttpClientPool>(value),
    );
  }
}

String _$directHttpClientPoolHash() =>
    r'803348d03fb98a07c9002432d8f7ba6ce971695b';

/// Runtime status and lifecycle actions for one device-owned Ollama profile.
///
/// The family auto-disposes when no model selector is visible, so `/api/ps`
/// does not become a background polling request.

@ProviderFor(OllamaModelLifecycle)
final ollamaModelLifecycleProvider = OllamaModelLifecycleFamily._();

/// Runtime status and lifecycle actions for one device-owned Ollama profile.
///
/// The family auto-disposes when no model selector is visible, so `/api/ps`
/// does not become a background polling request.
final class OllamaModelLifecycleProvider
    extends
        $AsyncNotifierProvider<
          OllamaModelLifecycle,
          OllamaModelLifecycleState
        > {
  /// Runtime status and lifecycle actions for one device-owned Ollama profile.
  ///
  /// The family auto-disposes when no model selector is visible, so `/api/ps`
  /// does not become a background polling request.
  OllamaModelLifecycleProvider._({
    required OllamaModelLifecycleFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'ollamaModelLifecycleProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$ollamaModelLifecycleHash();

  @override
  String toString() {
    return r'ollamaModelLifecycleProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  OllamaModelLifecycle create() => OllamaModelLifecycle();

  @override
  bool operator ==(Object other) {
    return other is OllamaModelLifecycleProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$ollamaModelLifecycleHash() =>
    r'98e98fd1fa1c7a9f5d9f15cb59c9f86e57ea36a5';

/// Runtime status and lifecycle actions for one device-owned Ollama profile.
///
/// The family auto-disposes when no model selector is visible, so `/api/ps`
/// does not become a background polling request.

final class OllamaModelLifecycleFamily extends $Family
    with
        $ClassFamilyOverride<
          OllamaModelLifecycle,
          AsyncValue<OllamaModelLifecycleState>,
          OllamaModelLifecycleState,
          FutureOr<OllamaModelLifecycleState>,
          String
        > {
  OllamaModelLifecycleFamily._()
    : super(
        retry: null,
        name: r'ollamaModelLifecycleProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Runtime status and lifecycle actions for one device-owned Ollama profile.
  ///
  /// The family auto-disposes when no model selector is visible, so `/api/ps`
  /// does not become a background polling request.

  OllamaModelLifecycleProvider call(String profileId) =>
      OllamaModelLifecycleProvider._(argument: profileId, from: this);

  @override
  String toString() => r'ollamaModelLifecycleProvider';
}

/// Runtime status and lifecycle actions for one device-owned Ollama profile.
///
/// The family auto-disposes when no model selector is visible, so `/api/ps`
/// does not become a background polling request.

abstract class _$OllamaModelLifecycle
    extends $AsyncNotifier<OllamaModelLifecycleState> {
  late final _$args = ref.$arg as String;
  String get profileId => _$args;

  FutureOr<OllamaModelLifecycleState> build(String profileId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<OllamaModelLifecycleState>,
              OllamaModelLifecycleState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<OllamaModelLifecycleState>,
                OllamaModelLifecycleState
              >,
              AsyncValue<OllamaModelLifecycleState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(_directDiscoveryGate)
final _directDiscoveryGateProvider = _DirectDiscoveryGateProvider._();

final class _DirectDiscoveryGateProvider
    extends
        $FunctionalProvider<
          _DirectDiscoveryGate,
          _DirectDiscoveryGate,
          _DirectDiscoveryGate
        >
    with $Provider<_DirectDiscoveryGate> {
  _DirectDiscoveryGateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'_directDiscoveryGateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$_directDiscoveryGateHash();

  @$internal
  @override
  $ProviderElement<_DirectDiscoveryGate> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  _DirectDiscoveryGate create(Ref ref) {
    return _directDiscoveryGate(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(_DirectDiscoveryGate value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<_DirectDiscoveryGate>(value),
    );
  }
}

String _$_directDiscoveryGateHash() =>
    r'829b4f288b4a6ba50ab52caa761d3c3b329b41a1';
