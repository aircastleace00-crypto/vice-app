// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notes_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for the list of all notes with user information.

@ProviderFor(NotesList)
final notesListProvider = NotesListProvider._();

/// Provider for the list of all notes with user information.
final class NotesListProvider
    extends $AsyncNotifierProvider<NotesList, List<Note>> {
  /// Provider for the list of all notes with user information.
  NotesListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notesListProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notesListHash();

  @$internal
  @override
  NotesList create() => NotesList();
}

String _$notesListHash() => r'98772940ed3ff8a8b60545de775393391df8e77c';

/// Provider for the list of all notes with user information.

abstract class _$NotesList extends $AsyncNotifier<List<Note>> {
  FutureOr<List<Note>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Note>>, List<Note>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Note>>, List<Note>>,
              AsyncValue<List<Note>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Provider for a single note by ID.

@ProviderFor(noteById)
final noteByIdProvider = NoteByIdFamily._();

/// Provider for a single note by ID.

final class NoteByIdProvider
    extends $FunctionalProvider<AsyncValue<Note?>, Note?, FutureOr<Note?>>
    with $FutureModifier<Note?>, $FutureProvider<Note?> {
  /// Provider for a single note by ID.
  NoteByIdProvider._({
    required NoteByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'noteByIdProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$noteByIdHash();

  @override
  String toString() {
    return r'noteByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Note?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Note?> create(Ref ref) {
    final argument = this.argument as String;
    return noteById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is NoteByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$noteByIdHash() => r'6ab1181d51b50d536c021ddc79ae240370c6a5bc';

/// Provider for a single note by ID.

final class NoteByIdFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Note?>, String> {
  NoteByIdFamily._()
    : super(
        retry: null,
        name: r'noteByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Provider for a single note by ID.

  NoteByIdProvider call(String id) =>
      NoteByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'noteByIdProvider';
}

/// Provider that returns notes grouped by time range.

@ProviderFor(notesGroupedByTime)
final notesGroupedByTimeProvider = NotesGroupedByTimeProvider._();

/// Provider that returns notes grouped by time range.

final class NotesGroupedByTimeProvider
    extends
        $FunctionalProvider<
          Map<TimeRange, List<Note>>,
          Map<TimeRange, List<Note>>,
          Map<TimeRange, List<Note>>
        >
    with $Provider<Map<TimeRange, List<Note>>> {
  /// Provider that returns notes grouped by time range.
  NotesGroupedByTimeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notesGroupedByTimeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notesGroupedByTimeHash();

  @$internal
  @override
  $ProviderElement<Map<TimeRange, List<Note>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  Map<TimeRange, List<Note>> create(Ref ref) {
    return notesGroupedByTime(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<TimeRange, List<Note>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<TimeRange, List<Note>>>(value),
    );
  }
}

String _$notesGroupedByTimeHash() =>
    r'cc6266c2838df0a4278e28cb91060b5bf8cc089b';

/// Provider for notes filtered by search query.

@ProviderFor(filteredNotes)
final filteredNotesProvider = FilteredNotesFamily._();

/// Provider for notes filtered by search query.

final class FilteredNotesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Note>>,
          List<Note>,
          FutureOr<List<Note>>
        >
    with $FutureModifier<List<Note>>, $FutureProvider<List<Note>> {
  /// Provider for notes filtered by search query.
  FilteredNotesProvider._({
    required FilteredNotesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'filteredNotesProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$filteredNotesHash();

  @override
  String toString() {
    return r'filteredNotesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Note>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Note>> create(Ref ref) {
    final argument = this.argument as String;
    return filteredNotes(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FilteredNotesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$filteredNotesHash() => r'64102b59815a95710395d1592c270d85ac10c79f';

/// Provider for notes filtered by search query.

final class FilteredNotesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Note>>, String> {
  FilteredNotesFamily._()
    : super(
        retry: null,
        name: r'filteredNotesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Provider for notes filtered by search query.

  FilteredNotesProvider call(String query) =>
      FilteredNotesProvider._(argument: query, from: this);

  @override
  String toString() => r'filteredNotesProvider';
}

/// Provider for creating a new note.

@ProviderFor(NoteCreator)
final noteCreatorProvider = NoteCreatorProvider._();

/// Provider for creating a new note.
final class NoteCreatorProvider
    extends $NotifierProvider<NoteCreator, AsyncValue<Note?>> {
  /// Provider for creating a new note.
  NoteCreatorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noteCreatorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noteCreatorHash();

  @$internal
  @override
  NoteCreator create() => NoteCreator();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Note?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<Note?>>(value),
    );
  }
}

String _$noteCreatorHash() => r'3f8b249914b0f9e0f813557fb03725de6ca83289';

/// Provider for creating a new note.

abstract class _$NoteCreator extends $Notifier<AsyncValue<Note?>> {
  AsyncValue<Note?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Note?>, AsyncValue<Note?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Note?>, AsyncValue<Note?>>,
              AsyncValue<Note?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Provider for updating an existing note.

@ProviderFor(NoteUpdater)
final noteUpdaterProvider = NoteUpdaterProvider._();

/// Provider for updating an existing note.
final class NoteUpdaterProvider
    extends $NotifierProvider<NoteUpdater, AsyncValue<Note?>> {
  /// Provider for updating an existing note.
  NoteUpdaterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noteUpdaterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noteUpdaterHash();

  @$internal
  @override
  NoteUpdater create() => NoteUpdater();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Note?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<Note?>>(value),
    );
  }
}

String _$noteUpdaterHash() => r'2b29b577448a11149542ccc5d1934d7f734db99e';

/// Provider for updating an existing note.

abstract class _$NoteUpdater extends $Notifier<AsyncValue<Note?>> {
  AsyncValue<Note?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Note?>, AsyncValue<Note?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Note?>, AsyncValue<Note?>>,
              AsyncValue<Note?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Provider for toggling a note's pinned state.

@ProviderFor(NotePinToggler)
final notePinTogglerProvider = NotePinTogglerProvider._();

/// Provider for toggling a note's pinned state.
final class NotePinTogglerProvider
    extends $NotifierProvider<NotePinToggler, AsyncValue<Note?>> {
  /// Provider for toggling a note's pinned state.
  NotePinTogglerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notePinTogglerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notePinTogglerHash();

  @$internal
  @override
  NotePinToggler create() => NotePinToggler();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Note?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<Note?>>(value),
    );
  }
}

String _$notePinTogglerHash() => r'a30e69a43c65ca9058023713bfb28c5ceb52cb13';

/// Provider for toggling a note's pinned state.

abstract class _$NotePinToggler extends $Notifier<AsyncValue<Note?>> {
  AsyncValue<Note?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Note?>, AsyncValue<Note?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Note?>, AsyncValue<Note?>>,
              AsyncValue<Note?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Provider for deleting a note.

@ProviderFor(NoteDeleter)
final noteDeleterProvider = NoteDeleterProvider._();

/// Provider for deleting a note.
final class NoteDeleterProvider
    extends $NotifierProvider<NoteDeleter, AsyncValue<bool>> {
  /// Provider for deleting a note.
  NoteDeleterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noteDeleterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noteDeleterHash();

  @$internal
  @override
  NoteDeleter create() => NoteDeleter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<bool> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<bool>>(value),
    );
  }
}

String _$noteDeleterHash() => r'f3c0bf0c77c24a4ba6c42acf142b453a61f59a35';

/// Provider for deleting a note.

abstract class _$NoteDeleter extends $Notifier<AsyncValue<bool>> {
  AsyncValue<bool> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<bool>, AsyncValue<bool>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool>, AsyncValue<bool>>,
              AsyncValue<bool>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Provider for the currently active/selected note.

@ProviderFor(ActiveNote)
final activeNoteProvider = ActiveNoteProvider._();

/// Provider for the currently active/selected note.
final class ActiveNoteProvider extends $NotifierProvider<ActiveNote, Note?> {
  /// Provider for the currently active/selected note.
  ActiveNoteProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeNoteProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeNoteHash();

  @$internal
  @override
  ActiveNote create() => ActiveNote();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Note? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Note?>(value),
    );
  }
}

String _$activeNoteHash() => r'd0918836b95f5904e0898a2b39642c30bbf0ba79';

/// Provider for the currently active/selected note.

abstract class _$ActiveNote extends $Notifier<Note?> {
  Note? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Note?, Note?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Note?, Note?>,
              Note?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
