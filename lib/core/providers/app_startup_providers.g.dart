// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_startup_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// App-level startup/background task flow orchestrator.
///
/// Moves background initialization out of widgets and into a Riverpod controller,
/// keeping UI lean and business logic centralized while avoiding side effects
/// during provider build.

@ProviderFor(AppStartupFlow)
final appStartupFlowProvider = AppStartupFlowProvider._();

/// App-level startup/background task flow orchestrator.
///
/// Moves background initialization out of widgets and into a Riverpod controller,
/// keeping UI lean and business logic centralized while avoiding side effects
/// during provider build.
final class AppStartupFlowProvider
    extends $AsyncNotifierProvider<AppStartupFlow, void> {
  /// App-level startup/background task flow orchestrator.
  ///
  /// Moves background initialization out of widgets and into a Riverpod controller,
  /// keeping UI lean and business logic centralized while avoiding side effects
  /// during provider build.
  AppStartupFlowProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appStartupFlowProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appStartupFlowHash();

  @$internal
  @override
  AppStartupFlow create() => AppStartupFlow();
}

String _$appStartupFlowHash() => r'14087d7c3073ff3a73d0806f27b181c29457e352';

/// App-level startup/background task flow orchestrator.
///
/// Moves background initialization out of widgets and into a Riverpod controller,
/// keeping UI lean and business logic centralized while avoiding side effects
/// during provider build.

abstract class _$AppStartupFlow extends $AsyncNotifier<void> {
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
