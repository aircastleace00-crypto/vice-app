// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sidebar_search_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether the sidebar header search field is expanded.

@ProviderFor(SidebarHeaderSearchExpanded)
final sidebarHeaderSearchExpandedProvider =
    SidebarHeaderSearchExpandedProvider._();

/// Whether the sidebar header search field is expanded.
final class SidebarHeaderSearchExpandedProvider
    extends $NotifierProvider<SidebarHeaderSearchExpanded, bool> {
  /// Whether the sidebar header search field is expanded.
  SidebarHeaderSearchExpandedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sidebarHeaderSearchExpandedProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sidebarHeaderSearchExpandedHash();

  @$internal
  @override
  SidebarHeaderSearchExpanded create() => SidebarHeaderSearchExpanded();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$sidebarHeaderSearchExpandedHash() =>
    r'75fbccda11c37bb97cf354b9c96c11a25a78a14b';

/// Whether the sidebar header search field is expanded.

abstract class _$SidebarHeaderSearchExpanded extends $Notifier<bool> {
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

/// Shared search input for every searchable sidebar destination.

@ProviderFor(sidebarSearchFieldController)
final sidebarSearchFieldControllerProvider =
    SidebarSearchFieldControllerProvider._();

/// Shared search input for every searchable sidebar destination.

final class SidebarSearchFieldControllerProvider
    extends
        $FunctionalProvider<
          TextEditingController,
          TextEditingController,
          TextEditingController
        >
    with $Provider<TextEditingController> {
  /// Shared search input for every searchable sidebar destination.
  SidebarSearchFieldControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sidebarSearchFieldControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sidebarSearchFieldControllerHash();

  @$internal
  @override
  $ProviderElement<TextEditingController> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  TextEditingController create(Ref ref) {
    return sidebarSearchFieldController(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TextEditingController value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TextEditingController>(value),
    );
  }
}

String _$sidebarSearchFieldControllerHash() =>
    r'552e4403395f5c77e92e37935547b3a006f66f95';

@ProviderFor(sidebarSearchFieldFocusNode)
final sidebarSearchFieldFocusNodeProvider =
    SidebarSearchFieldFocusNodeProvider._();

final class SidebarSearchFieldFocusNodeProvider
    extends $FunctionalProvider<FocusNode, FocusNode, FocusNode>
    with $Provider<FocusNode> {
  SidebarSearchFieldFocusNodeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sidebarSearchFieldFocusNodeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sidebarSearchFieldFocusNodeHash();

  @$internal
  @override
  $ProviderElement<FocusNode> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FocusNode create(Ref ref) {
    return sidebarSearchFieldFocusNode(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FocusNode value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FocusNode>(value),
    );
  }
}

String _$sidebarSearchFieldFocusNodeHash() =>
    r'08af622311adda7b63c76a77389a7dc20c854c63';
