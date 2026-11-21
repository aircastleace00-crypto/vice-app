// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_view_tracker.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(activeView)
final activeViewProvider = ActiveViewProvider._();

final class ActiveViewProvider
    extends $FunctionalProvider<ActiveView, ActiveView, ActiveView>
    with $Provider<ActiveView> {
  ActiveViewProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeViewProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeViewHash();

  @$internal
  @override
  $ProviderElement<ActiveView> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ActiveView create(Ref ref) {
    return activeView(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ActiveView value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ActiveView>(value),
    );
  }
}

String _$activeViewHash() => r'cc8724b8218b5cbddff6ad3096cdb88bd603dbfa';
