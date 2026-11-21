// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workspace_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(WorkspaceModels)
final workspaceModelsProvider = WorkspaceModelsProvider._();

final class WorkspaceModelsProvider
    extends
        $AsyncNotifierProvider<
          WorkspaceModels,
          WorkspaceCollectionState<WorkspaceModelSummary>
        > {
  WorkspaceModelsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'workspaceModelsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$workspaceModelsHash();

  @$internal
  @override
  WorkspaceModels create() => WorkspaceModels();
}

String _$workspaceModelsHash() => r'9e55d90288a26da32775675492491f3667d4c738';

abstract class _$WorkspaceModels
    extends $AsyncNotifier<WorkspaceCollectionState<WorkspaceModelSummary>> {
  FutureOr<WorkspaceCollectionState<WorkspaceModelSummary>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<WorkspaceCollectionState<WorkspaceModelSummary>>,
              WorkspaceCollectionState<WorkspaceModelSummary>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<WorkspaceCollectionState<WorkspaceModelSummary>>,
                WorkspaceCollectionState<WorkspaceModelSummary>
              >,
              AsyncValue<WorkspaceCollectionState<WorkspaceModelSummary>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(workspaceModelDetail)
final workspaceModelDetailProvider = WorkspaceModelDetailFamily._();

final class WorkspaceModelDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<WorkspaceModelDetail?>,
          WorkspaceModelDetail?,
          FutureOr<WorkspaceModelDetail?>
        >
    with
        $FutureModifier<WorkspaceModelDetail?>,
        $FutureProvider<WorkspaceModelDetail?> {
  WorkspaceModelDetailProvider._({
    required WorkspaceModelDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'workspaceModelDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$workspaceModelDetailHash();

  @override
  String toString() {
    return r'workspaceModelDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<WorkspaceModelDetail?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<WorkspaceModelDetail?> create(Ref ref) {
    final argument = this.argument as String;
    return workspaceModelDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is WorkspaceModelDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$workspaceModelDetailHash() =>
    r'46c3399ed76f73b0e9a586ab8a9117e440184842';

final class WorkspaceModelDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<WorkspaceModelDetail?>, String> {
  WorkspaceModelDetailFamily._()
    : super(
        retry: null,
        name: r'workspaceModelDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  WorkspaceModelDetailProvider call(String id) =>
      WorkspaceModelDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'workspaceModelDetailProvider';
}

@ProviderFor(WorkspaceKnowledge)
final workspaceKnowledgeProvider = WorkspaceKnowledgeProvider._();

final class WorkspaceKnowledgeProvider
    extends
        $AsyncNotifierProvider<
          WorkspaceKnowledge,
          WorkspaceCollectionState<WorkspaceKnowledgeSummary>
        > {
  WorkspaceKnowledgeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'workspaceKnowledgeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$workspaceKnowledgeHash();

  @$internal
  @override
  WorkspaceKnowledge create() => WorkspaceKnowledge();
}

String _$workspaceKnowledgeHash() =>
    r'2b820e00133a96e1ce232bd9b621ccc59c60d762';

abstract class _$WorkspaceKnowledge
    extends
        $AsyncNotifier<WorkspaceCollectionState<WorkspaceKnowledgeSummary>> {
  FutureOr<WorkspaceCollectionState<WorkspaceKnowledgeSummary>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<WorkspaceCollectionState<WorkspaceKnowledgeSummary>>,
              WorkspaceCollectionState<WorkspaceKnowledgeSummary>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<WorkspaceCollectionState<WorkspaceKnowledgeSummary>>,
                WorkspaceCollectionState<WorkspaceKnowledgeSummary>
              >,
              AsyncValue<WorkspaceCollectionState<WorkspaceKnowledgeSummary>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(workspaceKnowledgeDetail)
final workspaceKnowledgeDetailProvider = WorkspaceKnowledgeDetailFamily._();

final class WorkspaceKnowledgeDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<WorkspaceKnowledgeDetail?>,
          WorkspaceKnowledgeDetail?,
          FutureOr<WorkspaceKnowledgeDetail?>
        >
    with
        $FutureModifier<WorkspaceKnowledgeDetail?>,
        $FutureProvider<WorkspaceKnowledgeDetail?> {
  WorkspaceKnowledgeDetailProvider._({
    required WorkspaceKnowledgeDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'workspaceKnowledgeDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$workspaceKnowledgeDetailHash();

  @override
  String toString() {
    return r'workspaceKnowledgeDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<WorkspaceKnowledgeDetail?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<WorkspaceKnowledgeDetail?> create(Ref ref) {
    final argument = this.argument as String;
    return workspaceKnowledgeDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is WorkspaceKnowledgeDetailProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$workspaceKnowledgeDetailHash() =>
    r'fcc7ca259351906c168d43a7acf06bf33a08941d';

final class WorkspaceKnowledgeDetailFamily extends $Family
    with
        $FunctionalFamilyOverride<FutureOr<WorkspaceKnowledgeDetail?>, String> {
  WorkspaceKnowledgeDetailFamily._()
    : super(
        retry: null,
        name: r'workspaceKnowledgeDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  WorkspaceKnowledgeDetailProvider call(String id) =>
      WorkspaceKnowledgeDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'workspaceKnowledgeDetailProvider';
}

@ProviderFor(WorkspacePrompts)
final workspacePromptsProvider = WorkspacePromptsProvider._();

final class WorkspacePromptsProvider
    extends
        $AsyncNotifierProvider<
          WorkspacePrompts,
          WorkspaceCollectionState<WorkspacePromptSummary>
        > {
  WorkspacePromptsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'workspacePromptsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$workspacePromptsHash();

  @$internal
  @override
  WorkspacePrompts create() => WorkspacePrompts();
}

String _$workspacePromptsHash() => r'db875cb2a5a149138dabd78df7357e2437dbe2cd';

abstract class _$WorkspacePrompts
    extends $AsyncNotifier<WorkspaceCollectionState<WorkspacePromptSummary>> {
  FutureOr<WorkspaceCollectionState<WorkspacePromptSummary>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<WorkspaceCollectionState<WorkspacePromptSummary>>,
              WorkspaceCollectionState<WorkspacePromptSummary>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<WorkspaceCollectionState<WorkspacePromptSummary>>,
                WorkspaceCollectionState<WorkspacePromptSummary>
              >,
              AsyncValue<WorkspaceCollectionState<WorkspacePromptSummary>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(workspacePromptDetail)
final workspacePromptDetailProvider = WorkspacePromptDetailFamily._();

final class WorkspacePromptDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<WorkspacePromptDetail?>,
          WorkspacePromptDetail?,
          FutureOr<WorkspacePromptDetail?>
        >
    with
        $FutureModifier<WorkspacePromptDetail?>,
        $FutureProvider<WorkspacePromptDetail?> {
  WorkspacePromptDetailProvider._({
    required WorkspacePromptDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'workspacePromptDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$workspacePromptDetailHash();

  @override
  String toString() {
    return r'workspacePromptDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<WorkspacePromptDetail?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<WorkspacePromptDetail?> create(Ref ref) {
    final argument = this.argument as String;
    return workspacePromptDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is WorkspacePromptDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$workspacePromptDetailHash() =>
    r'6bcbc3b45d4243e5ed64c918a6ff2c0715768356';

final class WorkspacePromptDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<WorkspacePromptDetail?>, String> {
  WorkspacePromptDetailFamily._()
    : super(
        retry: null,
        name: r'workspacePromptDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  WorkspacePromptDetailProvider call(String id) =>
      WorkspacePromptDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'workspacePromptDetailProvider';
}

@ProviderFor(WorkspaceTools)
final workspaceToolsProvider = WorkspaceToolsProvider._();

final class WorkspaceToolsProvider
    extends
        $AsyncNotifierProvider<
          WorkspaceTools,
          WorkspaceCollectionState<WorkspaceToolSummary>
        > {
  WorkspaceToolsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'workspaceToolsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$workspaceToolsHash();

  @$internal
  @override
  WorkspaceTools create() => WorkspaceTools();
}

String _$workspaceToolsHash() => r'7cd92525149833be37cb58a9687a9f9a963912ac';

abstract class _$WorkspaceTools
    extends $AsyncNotifier<WorkspaceCollectionState<WorkspaceToolSummary>> {
  FutureOr<WorkspaceCollectionState<WorkspaceToolSummary>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<WorkspaceCollectionState<WorkspaceToolSummary>>,
              WorkspaceCollectionState<WorkspaceToolSummary>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<WorkspaceCollectionState<WorkspaceToolSummary>>,
                WorkspaceCollectionState<WorkspaceToolSummary>
              >,
              AsyncValue<WorkspaceCollectionState<WorkspaceToolSummary>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(workspaceToolDetail)
final workspaceToolDetailProvider = WorkspaceToolDetailFamily._();

final class WorkspaceToolDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<WorkspaceToolDetail?>,
          WorkspaceToolDetail?,
          FutureOr<WorkspaceToolDetail?>
        >
    with
        $FutureModifier<WorkspaceToolDetail?>,
        $FutureProvider<WorkspaceToolDetail?> {
  WorkspaceToolDetailProvider._({
    required WorkspaceToolDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'workspaceToolDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$workspaceToolDetailHash();

  @override
  String toString() {
    return r'workspaceToolDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<WorkspaceToolDetail?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<WorkspaceToolDetail?> create(Ref ref) {
    final argument = this.argument as String;
    return workspaceToolDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is WorkspaceToolDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$workspaceToolDetailHash() =>
    r'947c03b8d10ab357ef4f0f668914e7d8b5e3ca27';

final class WorkspaceToolDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<WorkspaceToolDetail?>, String> {
  WorkspaceToolDetailFamily._()
    : super(
        retry: null,
        name: r'workspaceToolDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  WorkspaceToolDetailProvider call(String id) =>
      WorkspaceToolDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'workspaceToolDetailProvider';
}

@ProviderFor(WorkspaceSkills)
final workspaceSkillsProvider = WorkspaceSkillsProvider._();

final class WorkspaceSkillsProvider
    extends
        $AsyncNotifierProvider<
          WorkspaceSkills,
          WorkspaceCollectionState<WorkspaceSkillSummary>
        > {
  WorkspaceSkillsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'workspaceSkillsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$workspaceSkillsHash();

  @$internal
  @override
  WorkspaceSkills create() => WorkspaceSkills();
}

String _$workspaceSkillsHash() => r'941885350a3879a4401f87a5bda0ce02eab9d235';

abstract class _$WorkspaceSkills
    extends $AsyncNotifier<WorkspaceCollectionState<WorkspaceSkillSummary>> {
  FutureOr<WorkspaceCollectionState<WorkspaceSkillSummary>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<WorkspaceCollectionState<WorkspaceSkillSummary>>,
              WorkspaceCollectionState<WorkspaceSkillSummary>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<WorkspaceCollectionState<WorkspaceSkillSummary>>,
                WorkspaceCollectionState<WorkspaceSkillSummary>
              >,
              AsyncValue<WorkspaceCollectionState<WorkspaceSkillSummary>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(workspaceSkillDetail)
final workspaceSkillDetailProvider = WorkspaceSkillDetailFamily._();

final class WorkspaceSkillDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<WorkspaceSkillDetail?>,
          WorkspaceSkillDetail?,
          FutureOr<WorkspaceSkillDetail?>
        >
    with
        $FutureModifier<WorkspaceSkillDetail?>,
        $FutureProvider<WorkspaceSkillDetail?> {
  WorkspaceSkillDetailProvider._({
    required WorkspaceSkillDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'workspaceSkillDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$workspaceSkillDetailHash();

  @override
  String toString() {
    return r'workspaceSkillDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<WorkspaceSkillDetail?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<WorkspaceSkillDetail?> create(Ref ref) {
    final argument = this.argument as String;
    return workspaceSkillDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is WorkspaceSkillDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$workspaceSkillDetailHash() =>
    r'c8caf873691a73d68c093716a620e2c3a6099869';

final class WorkspaceSkillDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<WorkspaceSkillDetail?>, String> {
  WorkspaceSkillDetailFamily._()
    : super(
        retry: null,
        name: r'workspaceSkillDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  WorkspaceSkillDetailProvider call(String id) =>
      WorkspaceSkillDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'workspaceSkillDetailProvider';
}
