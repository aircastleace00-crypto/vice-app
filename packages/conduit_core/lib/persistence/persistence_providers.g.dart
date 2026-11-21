// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'persistence_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides access to eagerly opened Hive boxes. Must be overridden in [main].

@ProviderFor(hiveBoxes)
final hiveBoxesProvider = HiveBoxesProvider._();

/// Provides access to eagerly opened Hive boxes. Must be overridden in [main].

final class HiveBoxesProvider
    extends $FunctionalProvider<HiveBoxes, HiveBoxes, HiveBoxes>
    with $Provider<HiveBoxes> {
  /// Provides access to eagerly opened Hive boxes. Must be overridden in [main].
  HiveBoxesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hiveBoxesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hiveBoxesHash();

  @$internal
  @override
  $ProviderElement<HiveBoxes> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  HiveBoxes create(Ref ref) {
    return hiveBoxes(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HiveBoxes value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HiveBoxes>(value),
    );
  }
}

String _$hiveBoxesHash() => r'8f838c6c16b94ad0547d8aa61f588139730a1b6a';
