// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_upload_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// `keepAlive` so the controller's in-flight tracking + `ref` survive across
/// rebuilds (an upload can outlive the widget that started it). Every former
/// `enqueueUploadMedia` call site reads this instead.

@ProviderFor(mediaUploadController)
final mediaUploadControllerProvider = MediaUploadControllerProvider._();

/// `keepAlive` so the controller's in-flight tracking + `ref` survive across
/// rebuilds (an upload can outlive the widget that started it). Every former
/// `enqueueUploadMedia` call site reads this instead.

final class MediaUploadControllerProvider
    extends
        $FunctionalProvider<
          MediaUploadController,
          MediaUploadController,
          MediaUploadController
        >
    with $Provider<MediaUploadController> {
  /// `keepAlive` so the controller's in-flight tracking + `ref` survive across
  /// rebuilds (an upload can outlive the widget that started it). Every former
  /// `enqueueUploadMedia` call site reads this instead.
  MediaUploadControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mediaUploadControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mediaUploadControllerHash();

  @$internal
  @override
  $ProviderElement<MediaUploadController> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MediaUploadController create(Ref ref) {
    return mediaUploadController(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MediaUploadController value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MediaUploadController>(value),
    );
  }
}

String _$mediaUploadControllerHash() =>
    r'82b79404b8eadc0b63fbe7bc5b33ff220c07a2a0';
