// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_api_client.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Overridable seam for engine tests; null when no [ApiService] is available
/// (no active server / reviewer mode).

@ProviderFor(syncApiClient)
final syncApiClientProvider = SyncApiClientProvider._();

/// Overridable seam for engine tests; null when no [ApiService] is available
/// (no active server / reviewer mode).

final class SyncApiClientProvider
    extends $FunctionalProvider<SyncApiClient?, SyncApiClient?, SyncApiClient?>
    with $Provider<SyncApiClient?> {
  /// Overridable seam for engine tests; null when no [ApiService] is available
  /// (no active server / reviewer mode).
  SyncApiClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncApiClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncApiClientHash();

  @$internal
  @override
  $ProviderElement<SyncApiClient?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SyncApiClient? create(Ref ref) {
    return syncApiClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SyncApiClient? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SyncApiClient?>(value),
    );
  }
}

String _$syncApiClientHash() => r'17b2e0cc2f314cf24a1e260a506d2f3f64da8e61';
