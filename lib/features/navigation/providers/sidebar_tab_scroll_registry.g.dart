// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sidebar_tab_scroll_registry.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(sidebarTabScrollRegistry)
final sidebarTabScrollRegistryProvider = SidebarTabScrollRegistryProvider._();

final class SidebarTabScrollRegistryProvider
    extends
        $FunctionalProvider<
          SidebarTabScrollRegistry,
          SidebarTabScrollRegistry,
          SidebarTabScrollRegistry
        >
    with $Provider<SidebarTabScrollRegistry> {
  SidebarTabScrollRegistryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sidebarTabScrollRegistryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sidebarTabScrollRegistryHash();

  @$internal
  @override
  $ProviderElement<SidebarTabScrollRegistry> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SidebarTabScrollRegistry create(Ref ref) {
    return sidebarTabScrollRegistry(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SidebarTabScrollRegistry value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SidebarTabScrollRegistry>(value),
    );
  }
}

String _$sidebarTabScrollRegistryHash() =>
    r'f3c2741d06524ba2d44fac151dbf3871a882baf7';
