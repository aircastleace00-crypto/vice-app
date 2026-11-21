// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'animation_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for reduced motion preference

@ProviderFor(ReducedMotion)
final reducedMotionProvider = ReducedMotionProvider._();

/// Provider for reduced motion preference
final class ReducedMotionProvider
    extends $NotifierProvider<ReducedMotion, bool> {
  /// Provider for reduced motion preference
  ReducedMotionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reducedMotionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reducedMotionHash();

  @$internal
  @override
  ReducedMotion create() => ReducedMotion();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$reducedMotionHash() => r'7363e89bd64d29e1dcc4afac8d5ae5deaebbf130';

/// Provider for reduced motion preference

abstract class _$ReducedMotion extends $Notifier<bool> {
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
