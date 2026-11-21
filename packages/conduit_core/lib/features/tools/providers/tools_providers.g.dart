// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tools_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ToolsList)
final toolsListProvider = ToolsListProvider._();

final class ToolsListProvider
    extends $AsyncNotifierProvider<ToolsList, List<Tool>> {
  ToolsListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'toolsListProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$toolsListHash();

  @$internal
  @override
  ToolsList create() => ToolsList();
}

String _$toolsListHash() => r'653e5144ba380a98edfdabf54bfd7ee2233e6ba2';

abstract class _$ToolsList extends $AsyncNotifier<List<Tool>> {
  FutureOr<List<Tool>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Tool>>, List<Tool>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Tool>>, List<Tool>>,
              AsyncValue<List<Tool>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(SelectedToolIds)
final selectedToolIdsProvider = SelectedToolIdsProvider._();

final class SelectedToolIdsProvider
    extends $NotifierProvider<SelectedToolIds, List<String>> {
  SelectedToolIdsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedToolIdsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedToolIdsHash();

  @$internal
  @override
  SelectedToolIds create() => SelectedToolIds();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<String>>(value),
    );
  }
}

String _$selectedToolIdsHash() => r'c1782479431e7bf6c53d6f7fd0112a094f70fde0';

abstract class _$SelectedToolIds extends $Notifier<List<String>> {
  List<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<String>, List<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<String>, List<String>>,
              List<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Tracks the currently selected terminal server for chat completions.
///
/// This mirrors OpenWebUI's `selectedTerminalId` behavior. The value may be a
/// backend-managed terminal `id` or a direct terminal `url`.

@ProviderFor(SelectedTerminalId)
final selectedTerminalIdProvider = SelectedTerminalIdProvider._();

/// Tracks the currently selected terminal server for chat completions.
///
/// This mirrors OpenWebUI's `selectedTerminalId` behavior. The value may be a
/// backend-managed terminal `id` or a direct terminal `url`.
final class SelectedTerminalIdProvider
    extends $NotifierProvider<SelectedTerminalId, String?> {
  /// Tracks the currently selected terminal server for chat completions.
  ///
  /// This mirrors OpenWebUI's `selectedTerminalId` behavior. The value may be a
  /// backend-managed terminal `id` or a direct terminal `url`.
  SelectedTerminalIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedTerminalIdProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedTerminalIdHash();

  @$internal
  @override
  SelectedTerminalId create() => SelectedTerminalId();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$selectedTerminalIdHash() =>
    r'f7883fc3894b7e6eb42cb27170a895c82ea9f08f';

/// Tracks the currently selected terminal server for chat completions.
///
/// This mirrors OpenWebUI's `selectedTerminalId` behavior. The value may be a
/// backend-managed terminal `id` or a direct terminal `url`.

abstract class _$SelectedTerminalId extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Provider for selected filter IDs (toggle filters enabled by user).
///
/// These filters are dynamically created by OpenWebUI filters with
/// `toggle = True` set in their module. They appear as toggleable
/// buttons in the chat input UI.
///
/// Another model, like a new conversation, starts from that model's default
/// filters, as on Open WebUI.

@ProviderFor(SelectedFilterIds)
final selectedFilterIdsProvider = SelectedFilterIdsProvider._();

/// Provider for selected filter IDs (toggle filters enabled by user).
///
/// These filters are dynamically created by OpenWebUI filters with
/// `toggle = True` set in their module. They appear as toggleable
/// buttons in the chat input UI.
///
/// Another model, like a new conversation, starts from that model's default
/// filters, as on Open WebUI.
final class SelectedFilterIdsProvider
    extends $NotifierProvider<SelectedFilterIds, List<String>> {
  /// Provider for selected filter IDs (toggle filters enabled by user).
  ///
  /// These filters are dynamically created by OpenWebUI filters with
  /// `toggle = True` set in their module. They appear as toggleable
  /// buttons in the chat input UI.
  ///
  /// Another model, like a new conversation, starts from that model's default
  /// filters, as on Open WebUI.
  SelectedFilterIdsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedFilterIdsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedFilterIdsHash();

  @$internal
  @override
  SelectedFilterIds create() => SelectedFilterIds();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<String>>(value),
    );
  }
}

String _$selectedFilterIdsHash() => r'2554982ca7c82e43b8c8d71c6f1b7f259318599b';

/// Provider for selected filter IDs (toggle filters enabled by user).
///
/// These filters are dynamically created by OpenWebUI filters with
/// `toggle = True` set in their module. They appear as toggleable
/// buttons in the chat input UI.
///
/// Another model, like a new conversation, starts from that model's default
/// filters, as on Open WebUI.

abstract class _$SelectedFilterIds extends $Notifier<List<String>> {
  List<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<String>, List<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<String>, List<String>>,
              List<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
