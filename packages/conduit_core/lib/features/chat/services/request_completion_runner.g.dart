// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_completion_runner.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Concrete runner provider; overrides the core/sync seam at startup.
/// `keepAlive` so its `ref` survives for the engine's lifetime.

@ProviderFor(chatRequestCompletionRunner)
final chatRequestCompletionRunnerProvider =
    ChatRequestCompletionRunnerProvider._();

/// Concrete runner provider; overrides the core/sync seam at startup.
/// `keepAlive` so its `ref` survives for the engine's lifetime.

final class ChatRequestCompletionRunnerProvider
    extends
        $FunctionalProvider<
          RequestCompletionRunner,
          RequestCompletionRunner,
          RequestCompletionRunner
        >
    with $Provider<RequestCompletionRunner> {
  /// Concrete runner provider; overrides the core/sync seam at startup.
  /// `keepAlive` so its `ref` survives for the engine's lifetime.
  ChatRequestCompletionRunnerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatRequestCompletionRunnerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatRequestCompletionRunnerHash();

  @$internal
  @override
  $ProviderElement<RequestCompletionRunner> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RequestCompletionRunner create(Ref ref) {
    return chatRequestCompletionRunner(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RequestCompletionRunner value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RequestCompletionRunner>(value),
    );
  }
}

String _$chatRequestCompletionRunnerHash() =>
    r'3dd7093cdc04c3030b0afce0d4deda70d67cc296';
