// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_intents_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Handles iOS App Intents for Siri/Shortcuts.
///
/// Native Swift code in AppDelegate.swift defines the App Intents with proper
/// titles, descriptions, and parameters. This coordinator sets up a method
/// channel to receive invocations and execute Flutter-side business logic.

@ProviderFor(AppIntentCoordinator)
final appIntentCoordinatorProvider = AppIntentCoordinatorProvider._();

/// Handles iOS App Intents for Siri/Shortcuts.
///
/// Native Swift code in AppDelegate.swift defines the App Intents with proper
/// titles, descriptions, and parameters. This coordinator sets up a method
/// channel to receive invocations and execute Flutter-side business logic.
final class AppIntentCoordinatorProvider
    extends $AsyncNotifierProvider<AppIntentCoordinator, void> {
  /// Handles iOS App Intents for Siri/Shortcuts.
  ///
  /// Native Swift code in AppDelegate.swift defines the App Intents with proper
  /// titles, descriptions, and parameters. This coordinator sets up a method
  /// channel to receive invocations and execute Flutter-side business logic.
  AppIntentCoordinatorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appIntentCoordinatorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appIntentCoordinatorHash();

  @$internal
  @override
  AppIntentCoordinator create() => AppIntentCoordinator();
}

String _$appIntentCoordinatorHash() =>
    r'1af4a6415738770b7f42f43ab66b8aa95e63eed3';

/// Handles iOS App Intents for Siri/Shortcuts.
///
/// Native Swift code in AppDelegate.swift defines the App Intents with proper
/// titles, descriptions, and parameters. This coordinator sets up a method
/// channel to receive invocations and execute Flutter-side business logic.

abstract class _$AppIntentCoordinator extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
