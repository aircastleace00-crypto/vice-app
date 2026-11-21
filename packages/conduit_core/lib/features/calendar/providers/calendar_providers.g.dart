// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The signed-in account's Open WebUI calendars and the agenda over them, kept
/// on the server.
///
/// Use is online only: the server owns events and expands recurring ones, so
/// nothing here stores, queues or expands anything on the device. Every
/// operation, loads included, is admitted for a [CalendarOwner] and rechecks
/// that account's capability before it sends.

@ProviderFor(CalendarAgenda)
final calendarAgendaProvider = CalendarAgendaProvider._();

/// The signed-in account's Open WebUI calendars and the agenda over them, kept
/// on the server.
///
/// Use is online only: the server owns events and expands recurring ones, so
/// nothing here stores, queues or expands anything on the device. Every
/// operation, loads included, is admitted for a [CalendarOwner] and rechecks
/// that account's capability before it sends.
final class CalendarAgendaProvider
    extends $AsyncNotifierProvider<CalendarAgenda, CalendarAgendaData> {
  /// The signed-in account's Open WebUI calendars and the agenda over them, kept
  /// on the server.
  ///
  /// Use is online only: the server owns events and expands recurring ones, so
  /// nothing here stores, queues or expands anything on the device. Every
  /// operation, loads included, is admitted for a [CalendarOwner] and rechecks
  /// that account's capability before it sends.
  CalendarAgendaProvider._()
    : super(
        from: null,
        argument: null,
        retry: _doNotRetryCalendarLoad,
        name: r'calendarAgendaProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calendarAgendaHash();

  @$internal
  @override
  CalendarAgenda create() => CalendarAgenda();
}

String _$calendarAgendaHash() => r'f298907a1b3ba25873853392bf8e2de961265055';

/// The signed-in account's Open WebUI calendars and the agenda over them, kept
/// on the server.
///
/// Use is online only: the server owns events and expands recurring ones, so
/// nothing here stores, queues or expands anything on the device. Every
/// operation, loads included, is admitted for a [CalendarOwner] and rechecks
/// that account's capability before it sends.

abstract class _$CalendarAgenda extends $AsyncNotifier<CalendarAgendaData> {
  FutureOr<CalendarAgendaData> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<CalendarAgendaData>, CalendarAgendaData>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CalendarAgendaData>, CalendarAgendaData>,
              AsyncValue<CalendarAgendaData>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
