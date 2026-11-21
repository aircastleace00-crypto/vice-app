// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sidebar_active_tab_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Stable identity of the active sidebar tab.
///
/// Persisting the identity instead of its visible position prevents optional
/// tabs from changing which feature is restored on the next launch. Each Open
/// WebUI account remembers its own tab, so switching restores where that
/// account was left.

@ProviderFor(SidebarActiveTab)
final sidebarActiveTabProvider = SidebarActiveTabProvider._();

/// Stable identity of the active sidebar tab.
///
/// Persisting the identity instead of its visible position prevents optional
/// tabs from changing which feature is restored on the next launch. Each Open
/// WebUI account remembers its own tab, so switching restores where that
/// account was left.
final class SidebarActiveTabProvider
    extends $NotifierProvider<SidebarActiveTab, SidebarTabId> {
  /// Stable identity of the active sidebar tab.
  ///
  /// Persisting the identity instead of its visible position prevents optional
  /// tabs from changing which feature is restored on the next launch. Each Open
  /// WebUI account remembers its own tab, so switching restores where that
  /// account was left.
  SidebarActiveTabProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sidebarActiveTabProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sidebarActiveTabHash();

  @$internal
  @override
  SidebarActiveTab create() => SidebarActiveTab();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SidebarTabId value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SidebarTabId>(value),
    );
  }
}

String _$sidebarActiveTabHash() => r'85d8506e0f80b90ee78e8003c73c4876c655369d';

/// Stable identity of the active sidebar tab.
///
/// Persisting the identity instead of its visible position prevents optional
/// tabs from changing which feature is restored on the next launch. Each Open
/// WebUI account remembers its own tab, so switching restores where that
/// account was left.

abstract class _$SidebarActiveTab extends $Notifier<SidebarTabId> {
  SidebarTabId build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SidebarTabId, SidebarTabId>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SidebarTabId, SidebarTabId>,
              SidebarTabId,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
