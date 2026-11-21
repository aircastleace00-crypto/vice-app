// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_state_manager.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Testable construction seam for the short-lived client used to validate
/// saved credentials against their owning server before a silent-login commit.

@ProviderFor(savedCredentialAuthApiFactory)
final savedCredentialAuthApiFactoryProvider =
    SavedCredentialAuthApiFactoryProvider._();

/// Testable construction seam for the short-lived client used to validate
/// saved credentials against their owning server before a silent-login commit.

final class SavedCredentialAuthApiFactoryProvider
    extends
        $FunctionalProvider<
          SavedCredentialAuthApiFactory,
          SavedCredentialAuthApiFactory,
          SavedCredentialAuthApiFactory
        >
    with $Provider<SavedCredentialAuthApiFactory> {
  /// Testable construction seam for the short-lived client used to validate
  /// saved credentials against their owning server before a silent-login commit.
  SavedCredentialAuthApiFactoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'savedCredentialAuthApiFactoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$savedCredentialAuthApiFactoryHash();

  @$internal
  @override
  $ProviderElement<SavedCredentialAuthApiFactory> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SavedCredentialAuthApiFactory create(Ref ref) {
    return savedCredentialAuthApiFactory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SavedCredentialAuthApiFactory value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SavedCredentialAuthApiFactory>(
        value,
      ),
    );
  }
}

String _$savedCredentialAuthApiFactoryHash() =>
    r'1b89d0a9a09cde84d5aca81224dcdea6010cd700';

/// Unified auth state manager - single source of truth for all auth operations

@ProviderFor(AuthStateManager)
final authStateManagerProvider = AuthStateManagerProvider._();

/// Unified auth state manager - single source of truth for all auth operations
final class AuthStateManagerProvider
    extends $AsyncNotifierProvider<AuthStateManager, AuthState> {
  /// Unified auth state manager - single source of truth for all auth operations
  AuthStateManagerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authStateManagerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authStateManagerHash();

  @$internal
  @override
  AuthStateManager create() => AuthStateManager();
}

String _$authStateManagerHash() => r'd75dc1ed1d6c305c19779e58c05c8ce53948ea2f';

/// Unified auth state manager - single source of truth for all auth operations

abstract class _$AuthStateManager extends $AsyncNotifier<AuthState> {
  FutureOr<AuthState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<AuthState>, AuthState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AuthState>, AuthState>,
              AsyncValue<AuthState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
