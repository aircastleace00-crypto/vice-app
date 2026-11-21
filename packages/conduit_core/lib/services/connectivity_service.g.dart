// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connectivity_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ConnectivityStatusNotifier)
final connectivityStatusProvider = ConnectivityStatusNotifierProvider._();

final class ConnectivityStatusNotifierProvider
    extends $NotifierProvider<ConnectivityStatusNotifier, ConnectivityStatus> {
  ConnectivityStatusNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'connectivityStatusProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$connectivityStatusNotifierHash();

  @$internal
  @override
  ConnectivityStatusNotifier create() => ConnectivityStatusNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConnectivityStatus value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConnectivityStatus>(value),
    );
  }
}

String _$connectivityStatusNotifierHash() =>
    r'aee7b180de1e8609c2306835d3ee27ce8a402e06';

abstract class _$ConnectivityStatusNotifier
    extends $Notifier<ConnectivityStatus> {
  ConnectivityStatus build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ConnectivityStatus, ConnectivityStatus>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ConnectivityStatus, ConnectivityStatus>,
              ConnectivityStatus,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
