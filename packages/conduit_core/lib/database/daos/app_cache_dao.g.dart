// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_cache_dao.dart';

// ignore_for_file: type=lint
mixin _$AppCacheDaoMixin on DatabaseAccessor<AppDatabase> {
  $AppCacheTable get appCache => attachedDatabase.appCache;
  AppCacheDaoManager get managers => AppCacheDaoManager(this);
}

class AppCacheDaoManager {
  final _$AppCacheDaoMixin _db;
  AppCacheDaoManager(this._db);
  $$AppCacheTableTableManager get appCache =>
      $$AppCacheTableTableManager(_db.attachedDatabase, _db.appCache);
}
