// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversation_selection_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ConversationSelection)
final conversationSelectionProvider = ConversationSelectionProvider._();

final class ConversationSelectionProvider
    extends
        $NotifierProvider<ConversationSelection, ConversationSelectionState> {
  ConversationSelectionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'conversationSelectionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$conversationSelectionHash();

  @$internal
  @override
  ConversationSelection create() => ConversationSelection();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConversationSelectionState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConversationSelectionState>(value),
    );
  }
}

String _$conversationSelectionHash() =>
    r'4cb85a99b418dd3deda2845dc798351a60b82598';

abstract class _$ConversationSelection
    extends $Notifier<ConversationSelectionState> {
  ConversationSelectionState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<ConversationSelectionState, ConversationSelectionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                ConversationSelectionState,
                ConversationSelectionState
              >,
              ConversationSelectionState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
