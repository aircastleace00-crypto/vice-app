// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prompts_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(promptsList)
final promptsListProvider = PromptsListProvider._();

final class PromptsListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Prompt>>,
          List<Prompt>,
          FutureOr<List<Prompt>>
        >
    with $FutureModifier<List<Prompt>>, $FutureProvider<List<Prompt>> {
  PromptsListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'promptsListProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$promptsListHash();

  @$internal
  @override
  $FutureProviderElement<List<Prompt>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Prompt>> create(Ref ref) {
    return promptsList(ref);
  }
}

String _$promptsListHash() => r'1da2f625ff473fd56ab2c9d552eec5e400cec08e';

@ProviderFor(ActivePromptCommand)
final activePromptCommandProvider = ActivePromptCommandProvider._();

final class ActivePromptCommandProvider
    extends $NotifierProvider<ActivePromptCommand, String?> {
  ActivePromptCommandProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activePromptCommandProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activePromptCommandHash();

  @$internal
  @override
  ActivePromptCommand create() => ActivePromptCommand();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$activePromptCommandHash() =>
    r'6de1e06ebe873cf3899c02cf8422ab13bdcf9cd2';

abstract class _$ActivePromptCommand extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
