// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_target_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Webhook destinations of the signed-in account, kept on the server.
///
/// Management is online only. Every operation, loads included, is admitted
/// for a [NotificationTargetsOwner] and rechecks that account's capability
/// before it sends. The destination URL never enters state: a destination
/// carries only the server's masked form, and a URL is sent only when the
/// caller passes a replacement.

@ProviderFor(NotificationTargets)
final notificationTargetsProvider = NotificationTargetsProvider._();

/// Webhook destinations of the signed-in account, kept on the server.
///
/// Management is online only. Every operation, loads included, is admitted
/// for a [NotificationTargetsOwner] and rechecks that account's capability
/// before it sends. The destination URL never enters state: a destination
/// carries only the server's masked form, and a URL is sent only when the
/// caller passes a replacement.
final class NotificationTargetsProvider
    extends
        $AsyncNotifierProvider<NotificationTargets, NotificationTargetsData> {
  /// Webhook destinations of the signed-in account, kept on the server.
  ///
  /// Management is online only. Every operation, loads included, is admitted
  /// for a [NotificationTargetsOwner] and rechecks that account's capability
  /// before it sends. The destination URL never enters state: a destination
  /// carries only the server's masked form, and a URL is sent only when the
  /// caller passes a replacement.
  NotificationTargetsProvider._()
    : super(
        from: null,
        argument: null,
        retry: _doNotRetryTargetsLoad,
        name: r'notificationTargetsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationTargetsHash();

  @$internal
  @override
  NotificationTargets create() => NotificationTargets();
}

String _$notificationTargetsHash() =>
    r'2c8575444d72d3fbd1363d352a9d7a327366db63';

/// Webhook destinations of the signed-in account, kept on the server.
///
/// Management is online only. Every operation, loads included, is admitted
/// for a [NotificationTargetsOwner] and rechecks that account's capability
/// before it sends. The destination URL never enters state: a destination
/// carries only the server's masked form, and a URL is sent only when the
/// caller passes a replacement.

abstract class _$NotificationTargets
    extends $AsyncNotifier<NotificationTargetsData> {
  FutureOr<NotificationTargetsData> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<NotificationTargetsData>,
              NotificationTargetsData
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<NotificationTargetsData>,
                NotificationTargetsData
              >,
              AsyncValue<NotificationTargetsData>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
