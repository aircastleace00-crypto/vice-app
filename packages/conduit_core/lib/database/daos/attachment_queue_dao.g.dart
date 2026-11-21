// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attachment_queue_dao.dart';

// ignore_for_file: type=lint
mixin _$AttachmentQueueDaoMixin on DatabaseAccessor<AppDatabase> {
  $AttachmentQueueTable get attachmentQueue => attachedDatabase.attachmentQueue;
  AttachmentQueueDaoManager get managers => AttachmentQueueDaoManager(this);
}

class AttachmentQueueDaoManager {
  final _$AttachmentQueueDaoMixin _db;
  AttachmentQueueDaoManager(this._db);
  $$AttachmentQueueTableTableManager get attachmentQueue =>
      $$AttachmentQueueTableTableManager(
        _db.attachedDatabase,
        _db.attachmentQueue,
      );
}
