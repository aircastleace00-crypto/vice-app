// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sidebar_tablet_width_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Preferred width for the persistent tablet sidebar.
///
/// Responsive layout constraints can temporarily display a narrower value
/// without overwriting this preference, so rotation and split-view changes are
/// reversible.

@ProviderFor(SidebarTabletWidth)
final sidebarTabletWidthProvider = SidebarTabletWidthProvider._();

/// Preferred width for the persistent tablet sidebar.
///
/// Responsive layout constraints can temporarily display a narrower value
/// without overwriting this preference, so rotation and split-view changes are
/// reversible.
final class SidebarTabletWidthProvider
    extends $NotifierProvider<SidebarTabletWidth, double> {
  /// Preferred width for the persistent tablet sidebar.
  ///
  /// Responsive layout constraints can temporarily display a narrower value
  /// without overwriting this preference, so rotation and split-view changes are
  /// reversible.
  SidebarTabletWidthProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sidebarTabletWidthProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sidebarTabletWidthHash();

  @$internal
  @override
  SidebarTabletWidth create() => SidebarTabletWidth();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(double value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<double>(value),
    );
  }
}

String _$sidebarTabletWidthHash() =>
    r'f5e1c3be706cda8af4ff9bc836041d879eb146eb';

/// Preferred width for the persistent tablet sidebar.
///
/// Responsive layout constraints can temporarily display a narrower value
/// without overwriting this preference, so rotation and split-view changes are
/// reversible.

abstract class _$SidebarTabletWidth extends $Notifier<double> {
  double build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<double, double>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<double, double>,
              double,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
