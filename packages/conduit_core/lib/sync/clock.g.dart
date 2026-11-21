// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clock.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(syncClock)
final syncClockProvider = SyncClockProvider._();

final class SyncClockProvider
    extends $FunctionalProvider<SyncClock, SyncClock, SyncClock>
    with $Provider<SyncClock> {
  SyncClockProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncClockProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncClockHash();

  @$internal
  @override
  $ProviderElement<SyncClock> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SyncClock create(Ref ref) {
    return syncClock(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SyncClock value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SyncClock>(value),
    );
  }
}

String _$syncClockHash() => r'82254d02ebf6e5cc06f1c991ea5e2f451da52ccd';
