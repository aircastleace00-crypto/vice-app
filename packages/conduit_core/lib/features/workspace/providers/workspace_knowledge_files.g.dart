// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workspace_knowledge_files.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns the file browser for a single knowledge base. Every mutation runs
/// through the shared stale-session guard and reconciles the chat-facing
/// knowledge consumers (knowledge bases list, knowledge cache, user files) plus
/// the workspace collection + detail providers.

@ProviderFor(WorkspaceKnowledgeFiles)
final workspaceKnowledgeFilesProvider = WorkspaceKnowledgeFilesFamily._();

/// Owns the file browser for a single knowledge base. Every mutation runs
/// through the shared stale-session guard and reconciles the chat-facing
/// knowledge consumers (knowledge bases list, knowledge cache, user files) plus
/// the workspace collection + detail providers.
final class WorkspaceKnowledgeFilesProvider
    extends
        $AsyncNotifierProvider<
          WorkspaceKnowledgeFiles,
          WorkspaceKnowledgeBrowserState
        > {
  /// Owns the file browser for a single knowledge base. Every mutation runs
  /// through the shared stale-session guard and reconciles the chat-facing
  /// knowledge consumers (knowledge bases list, knowledge cache, user files) plus
  /// the workspace collection + detail providers.
  WorkspaceKnowledgeFilesProvider._({
    required WorkspaceKnowledgeFilesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'workspaceKnowledgeFilesProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$workspaceKnowledgeFilesHash();

  @override
  String toString() {
    return r'workspaceKnowledgeFilesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  WorkspaceKnowledgeFiles create() => WorkspaceKnowledgeFiles();

  @override
  bool operator ==(Object other) {
    return other is WorkspaceKnowledgeFilesProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$workspaceKnowledgeFilesHash() =>
    r'674bb74b71de88b2fc726dabcdb229d27f204ba9';

/// Owns the file browser for a single knowledge base. Every mutation runs
/// through the shared stale-session guard and reconciles the chat-facing
/// knowledge consumers (knowledge bases list, knowledge cache, user files) plus
/// the workspace collection + detail providers.

final class WorkspaceKnowledgeFilesFamily extends $Family
    with
        $ClassFamilyOverride<
          WorkspaceKnowledgeFiles,
          AsyncValue<WorkspaceKnowledgeBrowserState>,
          WorkspaceKnowledgeBrowserState,
          FutureOr<WorkspaceKnowledgeBrowserState>,
          String
        > {
  WorkspaceKnowledgeFilesFamily._()
    : super(
        retry: null,
        name: r'workspaceKnowledgeFilesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Owns the file browser for a single knowledge base. Every mutation runs
  /// through the shared stale-session guard and reconciles the chat-facing
  /// knowledge consumers (knowledge bases list, knowledge cache, user files) plus
  /// the workspace collection + detail providers.

  WorkspaceKnowledgeFilesProvider call(String knowledgeId) =>
      WorkspaceKnowledgeFilesProvider._(argument: knowledgeId, from: this);

  @override
  String toString() => r'workspaceKnowledgeFilesProvider';
}

/// Owns the file browser for a single knowledge base. Every mutation runs
/// through the shared stale-session guard and reconciles the chat-facing
/// knowledge consumers (knowledge bases list, knowledge cache, user files) plus
/// the workspace collection + detail providers.

abstract class _$WorkspaceKnowledgeFiles
    extends $AsyncNotifier<WorkspaceKnowledgeBrowserState> {
  late final _$args = ref.$arg as String;
  String get knowledgeId => _$args;

  FutureOr<WorkspaceKnowledgeBrowserState> build(String knowledgeId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<WorkspaceKnowledgeBrowserState>,
              WorkspaceKnowledgeBrowserState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<WorkspaceKnowledgeBrowserState>,
                WorkspaceKnowledgeBrowserState
              >,
              AsyncValue<WorkspaceKnowledgeBrowserState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
