// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'automation_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The signed-in account's Open WebUI scheduled tasks, kept on the server.
///
/// Management is online only: the server runs a task on its own schedule, so
/// nothing here schedules, queues or stores a task on the device. Every
/// operation, loads included, is admitted for an [AutomationsOwner] and
/// rechecks that account's capability before it sends.

@ProviderFor(Automations)
final automationsProvider = AutomationsProvider._();

/// The signed-in account's Open WebUI scheduled tasks, kept on the server.
///
/// Management is online only: the server runs a task on its own schedule, so
/// nothing here schedules, queues or stores a task on the device. Every
/// operation, loads included, is admitted for an [AutomationsOwner] and
/// rechecks that account's capability before it sends.
final class AutomationsProvider
    extends $AsyncNotifierProvider<Automations, AutomationsData> {
  /// The signed-in account's Open WebUI scheduled tasks, kept on the server.
  ///
  /// Management is online only: the server runs a task on its own schedule, so
  /// nothing here schedules, queues or stores a task on the device. Every
  /// operation, loads included, is admitted for an [AutomationsOwner] and
  /// rechecks that account's capability before it sends.
  AutomationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: _doNotRetryAutomationsLoad,
        name: r'automationsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$automationsHash();

  @$internal
  @override
  Automations create() => Automations();
}

String _$automationsHash() => r'0f5e011479b0b251db0801c5bd88b6f9edebac23';

/// The signed-in account's Open WebUI scheduled tasks, kept on the server.
///
/// Management is online only: the server runs a task on its own schedule, so
/// nothing here schedules, queues or stores a task on the device. Every
/// operation, loads included, is admitted for an [AutomationsOwner] and
/// rechecks that account's capability before it sends.

abstract class _$Automations extends $AsyncNotifier<AutomationsData> {
  FutureOr<AutomationsData> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<AutomationsData>, AutomationsData>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AutomationsData>, AutomationsData>,
              AsyncValue<AutomationsData>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
