// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_sound_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(notificationSoundService)
final notificationSoundServiceProvider = NotificationSoundServiceProvider._();

final class NotificationSoundServiceProvider
    extends
        $FunctionalProvider<
          NotificationSoundService,
          NotificationSoundService,
          NotificationSoundService
        >
    with $Provider<NotificationSoundService> {
  NotificationSoundServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationSoundServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationSoundServiceHash();

  @$internal
  @override
  $ProviderElement<NotificationSoundService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NotificationSoundService create(Ref ref) {
    return notificationSoundService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotificationSoundService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotificationSoundService>(value),
    );
  }
}

String _$notificationSoundServiceHash() =>
    r'012fb520eaf38e219dc951909e59376f26a38f5b';
