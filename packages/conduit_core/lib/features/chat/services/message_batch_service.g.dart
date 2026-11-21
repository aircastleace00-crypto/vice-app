// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_batch_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for batch operation mode

@ProviderFor(BatchMode)
final batchModeProvider = BatchModeProvider._();

/// Provider for batch operation mode
final class BatchModeProvider extends $NotifierProvider<BatchMode, bool> {
  /// Provider for batch operation mode
  BatchModeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'batchModeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$batchModeHash();

  @$internal
  @override
  BatchMode create() => BatchMode();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$batchModeHash() => r'21f124336a1035fa7bb8ea15095b47b10f946714';

/// Provider for batch operation mode

abstract class _$BatchMode extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
