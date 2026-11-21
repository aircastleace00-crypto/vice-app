// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'queued_completion_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(queuedCompletionInfoByMessage)
final queuedCompletionInfoByMessageProvider =
    QueuedCompletionInfoByMessageProvider._();

final class QueuedCompletionInfoByMessageProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, QueuedCompletionInfo>>,
          Map<String, QueuedCompletionInfo>,
          Stream<Map<String, QueuedCompletionInfo>>
        >
    with
        $FutureModifier<Map<String, QueuedCompletionInfo>>,
        $StreamProvider<Map<String, QueuedCompletionInfo>> {
  QueuedCompletionInfoByMessageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'queuedCompletionInfoByMessageProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$queuedCompletionInfoByMessageHash();

  @$internal
  @override
  $StreamProviderElement<Map<String, QueuedCompletionInfo>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Map<String, QueuedCompletionInfo>> create(Ref ref) {
    return queuedCompletionInfoByMessage(ref);
  }
}

String _$queuedCompletionInfoByMessageHash() =>
    r'2b174853d185d8ff9db1026b66749f38c59c445c';

/// Per-row compatibility selector backed by one chat-scoped Drift watcher.
///
/// Keeping this as a StreamProvider family preserves the existing override
/// surface used by focused widget tests while avoiding one database watcher and
/// one JSON scan for every mounted assistant row in production.

@ProviderFor(queuedCompletionInfoForMessage)
final queuedCompletionInfoForMessageProvider =
    QueuedCompletionInfoForMessageFamily._();

/// Per-row compatibility selector backed by one chat-scoped Drift watcher.
///
/// Keeping this as a StreamProvider family preserves the existing override
/// surface used by focused widget tests while avoiding one database watcher and
/// one JSON scan for every mounted assistant row in production.

final class QueuedCompletionInfoForMessageProvider
    extends
        $FunctionalProvider<
          AsyncValue<QueuedCompletionInfo?>,
          QueuedCompletionInfo?,
          Stream<QueuedCompletionInfo?>
        >
    with
        $FutureModifier<QueuedCompletionInfo?>,
        $StreamProvider<QueuedCompletionInfo?> {
  /// Per-row compatibility selector backed by one chat-scoped Drift watcher.
  ///
  /// Keeping this as a StreamProvider family preserves the existing override
  /// surface used by focused widget tests while avoiding one database watcher and
  /// one JSON scan for every mounted assistant row in production.
  QueuedCompletionInfoForMessageProvider._({
    required QueuedCompletionInfoForMessageFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'queuedCompletionInfoForMessageProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$queuedCompletionInfoForMessageHash();

  @override
  String toString() {
    return r'queuedCompletionInfoForMessageProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<QueuedCompletionInfo?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<QueuedCompletionInfo?> create(Ref ref) {
    final argument = this.argument as String;
    return queuedCompletionInfoForMessage(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is QueuedCompletionInfoForMessageProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$queuedCompletionInfoForMessageHash() =>
    r'4e034667814f2bc11544f06f4f10784b4853ba8e';

/// Per-row compatibility selector backed by one chat-scoped Drift watcher.
///
/// Keeping this as a StreamProvider family preserves the existing override
/// surface used by focused widget tests while avoiding one database watcher and
/// one JSON scan for every mounted assistant row in production.

final class QueuedCompletionInfoForMessageFamily extends $Family
    with $FunctionalFamilyOverride<Stream<QueuedCompletionInfo?>, String> {
  QueuedCompletionInfoForMessageFamily._()
    : super(
        retry: null,
        name: r'queuedCompletionInfoForMessageProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Per-row compatibility selector backed by one chat-scoped Drift watcher.
  ///
  /// Keeping this as a StreamProvider family preserves the existing override
  /// surface used by focused widget tests while avoiding one database watcher and
  /// one JSON scan for every mounted assistant row in production.

  QueuedCompletionInfoForMessageProvider call(String assistantMessageId) =>
      QueuedCompletionInfoForMessageProvider._(
        argument: assistantMessageId,
        from: this,
      );

  @override
  String toString() => r'queuedCompletionInfoForMessageProvider';
}

@ProviderFor(queuedCompletionActions)
final queuedCompletionActionsProvider = QueuedCompletionActionsProvider._();

final class QueuedCompletionActionsProvider
    extends
        $FunctionalProvider<
          QueuedCompletionActions,
          QueuedCompletionActions,
          QueuedCompletionActions
        >
    with $Provider<QueuedCompletionActions> {
  QueuedCompletionActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'queuedCompletionActionsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$queuedCompletionActionsHash();

  @$internal
  @override
  $ProviderElement<QueuedCompletionActions> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  QueuedCompletionActions create(Ref ref) {
    return queuedCompletionActions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(QueuedCompletionActions value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<QueuedCompletionActions>(value),
    );
  }
}

String _$queuedCompletionActionsHash() =>
    r'2c2c04117aadef9280a2188e8fb7bd05b60dc44f';
