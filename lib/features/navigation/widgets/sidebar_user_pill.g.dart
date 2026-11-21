// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sidebar_user_pill.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(sidebarNativeAvatarBytes)
final sidebarNativeAvatarBytesProvider = SidebarNativeAvatarBytesFamily._();

final class SidebarNativeAvatarBytesProvider
    extends
        $FunctionalProvider<
          AsyncValue<Uint8List?>,
          Uint8List?,
          FutureOr<Uint8List?>
        >
    with $FutureModifier<Uint8List?>, $FutureProvider<Uint8List?> {
  SidebarNativeAvatarBytesProvider._({
    required SidebarNativeAvatarBytesFamily super.from,
    required SidebarNativeAvatarRequest super.argument,
  }) : super(
         retry: null,
         name: r'sidebarNativeAvatarBytesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$sidebarNativeAvatarBytesHash();

  @override
  String toString() {
    return r'sidebarNativeAvatarBytesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Uint8List?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Uint8List?> create(Ref ref) {
    final argument = this.argument as SidebarNativeAvatarRequest;
    return sidebarNativeAvatarBytes(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SidebarNativeAvatarBytesProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$sidebarNativeAvatarBytesHash() =>
    r'c7737d185c1c109fe5b38d479e996001b1689a88';

final class SidebarNativeAvatarBytesFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<Uint8List?>,
          SidebarNativeAvatarRequest
        > {
  SidebarNativeAvatarBytesFamily._()
    : super(
        retry: null,
        name: r'sidebarNativeAvatarBytesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SidebarNativeAvatarBytesProvider call(SidebarNativeAvatarRequest request) =>
      SidebarNativeAvatarBytesProvider._(argument: request, from: this);

  @override
  String toString() => r'sidebarNativeAvatarBytesProvider';
}

@ProviderFor(sidebarNativeAvatarRaster)
final sidebarNativeAvatarRasterProvider = SidebarNativeAvatarRasterFamily._();

final class SidebarNativeAvatarRasterProvider
    extends
        $FunctionalProvider<
          AsyncValue<Uint8List?>,
          Uint8List?,
          FutureOr<Uint8List?>
        >
    with $FutureModifier<Uint8List?>, $FutureProvider<Uint8List?> {
  SidebarNativeAvatarRasterProvider._({
    required SidebarNativeAvatarRasterFamily super.from,
    required SidebarNativeAvatarRasterRequest super.argument,
  }) : super(
         retry: null,
         name: r'sidebarNativeAvatarRasterProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$sidebarNativeAvatarRasterHash();

  @override
  String toString() {
    return r'sidebarNativeAvatarRasterProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Uint8List?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Uint8List?> create(Ref ref) {
    final argument = this.argument as SidebarNativeAvatarRasterRequest;
    return sidebarNativeAvatarRaster(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SidebarNativeAvatarRasterProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$sidebarNativeAvatarRasterHash() =>
    r'02ffb7ebc33939f4a1a6c197adabcf8b8a4ad75d';

final class SidebarNativeAvatarRasterFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<Uint8List?>,
          SidebarNativeAvatarRasterRequest
        > {
  SidebarNativeAvatarRasterFamily._()
    : super(
        retry: null,
        name: r'sidebarNativeAvatarRasterProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SidebarNativeAvatarRasterProvider call(
    SidebarNativeAvatarRasterRequest request,
  ) => SidebarNativeAvatarRasterProvider._(argument: request, from: this);

  @override
  String toString() => r'sidebarNativeAvatarRasterProvider';
}
