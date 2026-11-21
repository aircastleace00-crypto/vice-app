// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns per-server database lifecycle; never recreated (keepAlive).

@ProviderFor(databaseManager)
final databaseManagerProvider = DatabaseManagerProvider._();

/// Owns per-server database lifecycle; never recreated (keepAlive).

final class DatabaseManagerProvider
    extends
        $FunctionalProvider<DatabaseManager, DatabaseManager, DatabaseManager>
    with $Provider<DatabaseManager> {
  /// Owns per-server database lifecycle; never recreated (keepAlive).
  DatabaseManagerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'databaseManagerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$databaseManagerHash();

  @$internal
  @override
  $ProviderElement<DatabaseManager> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DatabaseManager create(Ref ref) {
    return databaseManager(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DatabaseManager value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DatabaseManager>(value),
    );
  }
}

String _$databaseManagerHash() => r'28a083d382359c5d00cc54fda4a63da36e396309';

/// The active server's database, or null when no active server / reviewer
/// mode (mirrors `apiServiceProvider`'s gate).
///
/// Rebuilds on active-server change; the manager swaps the open database and
/// every downstream Drift stream re-derives automatically. This provider does
/// NOT close the database in onDispose — the manager owns lifecycle.

@ProviderFor(appDatabase)
final appDatabaseProvider = AppDatabaseProvider._();

/// The active server's database, or null when no active server / reviewer
/// mode (mirrors `apiServiceProvider`'s gate).
///
/// Rebuilds on active-server change; the manager swaps the open database and
/// every downstream Drift stream re-derives automatically. This provider does
/// NOT close the database in onDispose — the manager owns lifecycle.

final class AppDatabaseProvider
    extends $FunctionalProvider<AppDatabase?, AppDatabase?, AppDatabase?>
    with $Provider<AppDatabase?> {
  /// The active server's database, or null when no active server / reviewer
  /// mode (mirrors `apiServiceProvider`'s gate).
  ///
  /// Rebuilds on active-server change; the manager swaps the open database and
  /// every downstream Drift stream re-derives automatically. This provider does
  /// NOT close the database in onDispose — the manager owns lifecycle.
  AppDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appDatabaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appDatabaseHash();

  @$internal
  @override
  $ProviderElement<AppDatabase?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppDatabase? create(Ref ref) {
    return appDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppDatabase? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppDatabase?>(value),
    );
  }
}

String _$appDatabaseHash() => r'2189fb832b1c585010422ea3d999dc1618bb1c44';
