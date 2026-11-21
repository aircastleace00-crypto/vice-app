// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reasoning_effort_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Loads private workspace-model parameters that OpenWebUI intentionally omits
/// from `/api/models`. The detail route returns them only to callers with write
/// access; read-only callers receive an empty params map.

@ProviderFor(serverModelReasoningEffort)
final serverModelReasoningEffortProvider = ServerModelReasoningEffortFamily._();

/// Loads private workspace-model parameters that OpenWebUI intentionally omits
/// from `/api/models`. The detail route returns them only to callers with write
/// access; read-only callers receive an empty params map.

final class ServerModelReasoningEffortProvider
    extends
        $FunctionalProvider<
          AsyncValue<ServerModelReasoningEffort>,
          ServerModelReasoningEffort,
          FutureOr<ServerModelReasoningEffort>
        >
    with
        $FutureModifier<ServerModelReasoningEffort>,
        $FutureProvider<ServerModelReasoningEffort> {
  /// Loads private workspace-model parameters that OpenWebUI intentionally omits
  /// from `/api/models`. The detail route returns them only to callers with write
  /// access; read-only callers receive an empty params map.
  ServerModelReasoningEffortProvider._({
    required ServerModelReasoningEffortFamily super.from,
    required Model super.argument,
  }) : super(
         retry: null,
         name: r'serverModelReasoningEffortProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$serverModelReasoningEffortHash();

  @override
  String toString() {
    return r'serverModelReasoningEffortProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ServerModelReasoningEffort> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ServerModelReasoningEffort> create(Ref ref) {
    final argument = this.argument as Model;
    return serverModelReasoningEffort(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ServerModelReasoningEffortProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$serverModelReasoningEffortHash() =>
    r'ea115eba56e4f94080eeb70f32d03509d9b442a8';

/// Loads private workspace-model parameters that OpenWebUI intentionally omits
/// from `/api/models`. The detail route returns them only to callers with write
/// access; read-only callers receive an empty params map.

final class ServerModelReasoningEffortFamily extends $Family
    with
        $FunctionalFamilyOverride<FutureOr<ServerModelReasoningEffort>, Model> {
  ServerModelReasoningEffortFamily._()
    : super(
        retry: null,
        name: r'serverModelReasoningEffortProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Loads private workspace-model parameters that OpenWebUI intentionally omits
  /// from `/api/models`. The detail route returns them only to callers with write
  /// access; read-only callers receive an empty params map.

  ServerModelReasoningEffortProvider call(Model model) =>
      ServerModelReasoningEffortProvider._(argument: model, from: this);

  @override
  String toString() => r'serverModelReasoningEffortProvider';
}

@ProviderFor(LocalReasoningEfforts)
final localReasoningEffortsProvider = LocalReasoningEffortsProvider._();

final class LocalReasoningEffortsProvider
    extends $NotifierProvider<LocalReasoningEfforts, Map<String, String>> {
  LocalReasoningEffortsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localReasoningEffortsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localReasoningEffortsHash();

  @$internal
  @override
  LocalReasoningEfforts create() => LocalReasoningEfforts();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, String>>(value),
    );
  }
}

String _$localReasoningEffortsHash() =>
    r'01c58c4dab4ddacdaf59367578292b646db94ff7';

abstract class _$LocalReasoningEfforts extends $Notifier<Map<String, String>> {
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
