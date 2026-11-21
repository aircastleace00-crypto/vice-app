// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_widget_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Handles home screen widget interactions for Android and iOS.
///
/// The widget provides quick actions:
/// - New Chat: Start a fresh conversation
/// - Camera: Take a photo and attach to chat
/// - Photos: Pick from gallery and attach to chat
/// - Clipboard: Paste clipboard content as prompt

@ProviderFor(HomeWidgetCoordinator)
final homeWidgetCoordinatorProvider = HomeWidgetCoordinatorProvider._();

/// Handles home screen widget interactions for Android and iOS.
///
/// The widget provides quick actions:
/// - New Chat: Start a fresh conversation
/// - Camera: Take a photo and attach to chat
/// - Photos: Pick from gallery and attach to chat
/// - Clipboard: Paste clipboard content as prompt
final class HomeWidgetCoordinatorProvider
    extends $AsyncNotifierProvider<HomeWidgetCoordinator, void> {
  /// Handles home screen widget interactions for Android and iOS.
  ///
  /// The widget provides quick actions:
  /// - New Chat: Start a fresh conversation
  /// - Camera: Take a photo and attach to chat
  /// - Photos: Pick from gallery and attach to chat
  /// - Clipboard: Paste clipboard content as prompt
  HomeWidgetCoordinatorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeWidgetCoordinatorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeWidgetCoordinatorHash();

  @$internal
  @override
  HomeWidgetCoordinator create() => HomeWidgetCoordinator();
}

String _$homeWidgetCoordinatorHash() =>
    r'4dd970c2b2235ad67d7573e1fcc678cf044d6e27';

/// Handles home screen widget interactions for Android and iOS.
///
/// The widget provides quick actions:
/// - New Chat: Start a fresh conversation
/// - Camera: Take a photo and attach to chat
/// - Photos: Pick from gallery and attach to chat
/// - Clipboard: Paste clipboard content as prompt

abstract class _$HomeWidgetCoordinator extends $AsyncNotifier<void> {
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
