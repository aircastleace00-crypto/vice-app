// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_input_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(voiceInputAvailable)
final voiceInputAvailableProvider = VoiceInputAvailableProvider._();

final class VoiceInputAvailableProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, FutureOr<bool>>
    with $FutureModifier<bool>, $FutureProvider<bool> {
  VoiceInputAvailableProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'voiceInputAvailableProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$voiceInputAvailableHash();

  @$internal
  @override
  $FutureProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<bool> create(Ref ref) {
    return voiceInputAvailable(ref);
  }
}

String _$voiceInputAvailableHash() =>
    r'5b8afde813f0108271dd92837407cefa6a995d4f';
