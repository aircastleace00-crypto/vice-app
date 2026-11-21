// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_actions_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(QuickActionsCoordinator)
final quickActionsCoordinatorProvider = QuickActionsCoordinatorProvider._();

final class QuickActionsCoordinatorProvider
    extends $AsyncNotifierProvider<QuickActionsCoordinator, void> {
  QuickActionsCoordinatorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quickActionsCoordinatorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quickActionsCoordinatorHash();

  @$internal
  @override
  QuickActionsCoordinator create() => QuickActionsCoordinator();
}

String _$quickActionsCoordinatorHash() =>
    r'44ed2e30ce7b9f3e41a987c1a53d2c488358cbef';

abstract class _$QuickActionsCoordinator extends $AsyncNotifier<void> {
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
