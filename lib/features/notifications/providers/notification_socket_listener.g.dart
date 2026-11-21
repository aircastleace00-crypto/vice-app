// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_socket_listener.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Builds the [NotificationRouter], wiring it to live app state. keepAlive so
/// its dedup memory persists across socket re-binds.

@ProviderFor(notificationRouter)
final notificationRouterProvider = NotificationRouterProvider._();

/// Builds the [NotificationRouter], wiring it to live app state. keepAlive so
/// its dedup memory persists across socket re-binds.

final class NotificationRouterProvider
    extends
        $FunctionalProvider<
          NotificationRouter,
          NotificationRouter,
          NotificationRouter
        >
    with $Provider<NotificationRouter> {
  /// Builds the [NotificationRouter], wiring it to live app state. keepAlive so
  /// its dedup memory persists across socket re-binds.
  NotificationRouterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationRouterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationRouterHash();

  @$internal
  @override
  $ProviderElement<NotificationRouter> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NotificationRouter create(Ref ref) {
    return notificationRouter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotificationRouter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotificationRouter>(value),
    );
  }
}

String _$notificationRouterHash() =>
    r'f9ac6c9f64331e2c4276b7c83949f6b85b696be8';

/// Single global subscriber that turns socket events into notifications.
///
/// Mirrors `ActiveChatsSync._bindSocket`: one chat handler + one channel
/// handler, both `requireFocus:false`, re-bound on socket change and on
/// reconnect. The [NotificationRouter] (not this class) owns all gating, so the
/// listener can run unconditionally — when notifications are disabled the router
/// simply drops everything.

@ProviderFor(NotificationSocketListener)
final notificationSocketListenerProvider =
    NotificationSocketListenerProvider._();

/// Single global subscriber that turns socket events into notifications.
///
/// Mirrors `ActiveChatsSync._bindSocket`: one chat handler + one channel
/// handler, both `requireFocus:false`, re-bound on socket change and on
/// reconnect. The [NotificationRouter] (not this class) owns all gating, so the
/// listener can run unconditionally — when notifications are disabled the router
/// simply drops everything.
final class NotificationSocketListenerProvider
    extends $NotifierProvider<NotificationSocketListener, void> {
  /// Single global subscriber that turns socket events into notifications.
  ///
  /// Mirrors `ActiveChatsSync._bindSocket`: one chat handler + one channel
  /// handler, both `requireFocus:false`, re-bound on socket change and on
  /// reconnect. The [NotificationRouter] (not this class) owns all gating, so the
  /// listener can run unconditionally — when notifications are disabled the router
  /// simply drops everything.
  NotificationSocketListenerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationSocketListenerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationSocketListenerHash();

  @$internal
  @override
  NotificationSocketListener create() => NotificationSocketListener();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$notificationSocketListenerHash() =>
    r'6820bdcbec634d2188106082cd9199fefc2d5973';

/// Single global subscriber that turns socket events into notifications.
///
/// Mirrors `ActiveChatsSync._bindSocket`: one chat handler + one channel
/// handler, both `requireFocus:false`, re-bound on socket change and on
/// reconnect. The [NotificationRouter] (not this class) owns all gating, so the
/// listener can run unconditionally — when notifications are disabled the router
/// simply drops everything.

abstract class _$NotificationSocketListener extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
