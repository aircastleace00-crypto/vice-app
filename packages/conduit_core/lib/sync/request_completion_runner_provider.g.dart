// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_completion_runner_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Inversion seam (E3) so `core/sync` never imports `features/chat`.
///
/// The concrete [RequestCompletionRunner] lives in
/// `features/chat/services/request_completion_runner.dart` (it touches the
/// streaming providers). The [SyncEngine]'s drainer reads THIS provider to get
/// the runner; `main.dart` `overrideWith`s it with the chat
/// implementation. Until overridden it is a throwing stub — the drainer only
/// invokes it for `requestCompletion` ops, which never exist before the chat
/// layer (and its override) is installed.

@ProviderFor(requestCompletionRunner)
final requestCompletionRunnerProvider = RequestCompletionRunnerProvider._();

/// Inversion seam (E3) so `core/sync` never imports `features/chat`.
///
/// The concrete [RequestCompletionRunner] lives in
/// `features/chat/services/request_completion_runner.dart` (it touches the
/// streaming providers). The [SyncEngine]'s drainer reads THIS provider to get
/// the runner; `main.dart` `overrideWith`s it with the chat
/// implementation. Until overridden it is a throwing stub — the drainer only
/// invokes it for `requestCompletion` ops, which never exist before the chat
/// layer (and its override) is installed.

final class RequestCompletionRunnerProvider
    extends
        $FunctionalProvider<
          RequestCompletionRunner,
          RequestCompletionRunner,
          RequestCompletionRunner
        >
    with $Provider<RequestCompletionRunner> {
  /// Inversion seam (E3) so `core/sync` never imports `features/chat`.
  ///
  /// The concrete [RequestCompletionRunner] lives in
  /// `features/chat/services/request_completion_runner.dart` (it touches the
  /// streaming providers). The [SyncEngine]'s drainer reads THIS provider to get
  /// the runner; `main.dart` `overrideWith`s it with the chat
  /// implementation. Until overridden it is a throwing stub — the drainer only
  /// invokes it for `requestCompletion` ops, which never exist before the chat
  /// layer (and its override) is installed.
  RequestCompletionRunnerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'requestCompletionRunnerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$requestCompletionRunnerHash();

  @$internal
  @override
  $ProviderElement<RequestCompletionRunner> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RequestCompletionRunner create(Ref ref) {
    return requestCompletionRunner(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RequestCompletionRunner value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RequestCompletionRunner>(value),
    );
  }
}

String _$requestCompletionRunnerHash() =>
    r'd87242a7be33b07f0aa02cb25623c553dbdd94e7';
