// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backoff.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(backoff)
final backoffProvider = BackoffProvider._();

final class BackoffProvider
    extends $FunctionalProvider<Backoff, Backoff, Backoff>
    with $Provider<Backoff> {
  BackoffProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'backoffProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backoffHash();

  @$internal
  @override
  $ProviderElement<Backoff> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Backoff create(Ref ref) {
    return backoff(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Backoff value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Backoff>(value),
    );
  }
}

String _$backoffHash() => r'701d8c75cd52a37a0884400ca9d1d492a975aa77';
