// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PrefilledInputText)
final prefilledInputTextProvider = PrefilledInputTextProvider._();

final class PrefilledInputTextProvider
    extends $NotifierProvider<PrefilledInputText, String?> {
  PrefilledInputTextProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'prefilledInputTextProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$prefilledInputTextHash();

  @$internal
  @override
  PrefilledInputText create() => PrefilledInputText();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$prefilledInputTextHash() =>
    r'88982d844b015ca34bc45558a2c7a60f89a1c6a4';

abstract class _$PrefilledInputText extends $Notifier<String?> {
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

@ProviderFor(InputFocusTrigger)
final inputFocusTriggerProvider = InputFocusTriggerProvider._();

final class InputFocusTriggerProvider
    extends $NotifierProvider<InputFocusTrigger, int> {
  InputFocusTriggerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inputFocusTriggerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inputFocusTriggerHash();

  @$internal
  @override
  InputFocusTrigger create() => InputFocusTrigger();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$inputFocusTriggerHash() => r'abda159d6b526865d0eecaba32c640ef73ef4079';

abstract class _$InputFocusTrigger extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(ComposerHasFocus)
final composerHasFocusProvider = ComposerHasFocusProvider._();

final class ComposerHasFocusProvider
    extends $NotifierProvider<ComposerHasFocus, bool> {
  ComposerHasFocusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'composerHasFocusProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$composerHasFocusHash();

  @$internal
  @override
  ComposerHasFocus create() => ComposerHasFocus();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$composerHasFocusHash() => r'5e6a25544cde3ed2d90e009b2691fb014ba3ecf8';

abstract class _$ComposerHasFocus extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(ComposerAutofocusEnabled)
final composerAutofocusEnabledProvider = ComposerAutofocusEnabledProvider._();

final class ComposerAutofocusEnabledProvider
    extends $NotifierProvider<ComposerAutofocusEnabled, bool> {
  ComposerAutofocusEnabledProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'composerAutofocusEnabledProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$composerAutofocusEnabledHash();

  @$internal
  @override
  ComposerAutofocusEnabled create() => ComposerAutofocusEnabled();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$composerAutofocusEnabledHash() =>
    r'3391abedb77c089136be9018102f66e20680b14b';

abstract class _$ComposerAutofocusEnabled extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// The content of the currently streaming assistant message.
/// Only the actively streaming message widget should watch this.
/// This avoids rebuilding all visible messages on every chunk.

@ProviderFor(StreamingContent)
final streamingContentProvider = StreamingContentProvider._();

/// The content of the currently streaming assistant message.
/// Only the actively streaming message widget should watch this.
/// This avoids rebuilding all visible messages on every chunk.
final class StreamingContentProvider
    extends $NotifierProvider<StreamingContent, String?> {
  /// The content of the currently streaming assistant message.
  /// Only the actively streaming message widget should watch this.
  /// This avoids rebuilding all visible messages on every chunk.
  StreamingContentProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'streamingContentProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$streamingContentHash();

  @$internal
  @override
  StreamingContent create() => StreamingContent();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$streamingContentHash() => r'8811f3745eec2d601e50e376f748ce84705f6373';

/// The content of the currently streaming assistant message.
/// Only the actively streaming message widget should watch this.
/// This avoids rebuilding all visible messages on every chunk.

abstract class _$StreamingContent extends $Notifier<String?> {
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

@ProviderFor(IsLoadingConversation)
final isLoadingConversationProvider = IsLoadingConversationProvider._();

final class IsLoadingConversationProvider
    extends $NotifierProvider<IsLoadingConversation, bool> {
  IsLoadingConversationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isLoadingConversationProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isLoadingConversationHash();

  @$internal
  @override
  IsLoadingConversation create() => IsLoadingConversation();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isLoadingConversationHash() =>
    r'3c3c73bdb5e31a9a7a2ac638dd40ba41ab95d3cd';

abstract class _$IsLoadingConversation extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
