// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forgot_password_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(forgotPasswordRepository)
final forgotPasswordRepositoryProvider = ForgotPasswordRepositoryProvider._();

final class ForgotPasswordRepositoryProvider
    extends
        $FunctionalProvider<
          ForgotPasswordRepository,
          ForgotPasswordRepository,
          ForgotPasswordRepository
        >
    with $Provider<ForgotPasswordRepository> {
  ForgotPasswordRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'forgotPasswordRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$forgotPasswordRepositoryHash();

  @$internal
  @override
  $ProviderElement<ForgotPasswordRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ForgotPasswordRepository create(Ref ref) {
    return forgotPasswordRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ForgotPasswordRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ForgotPasswordRepository>(value),
    );
  }
}

String _$forgotPasswordRepositoryHash() =>
    r'0254c623647abf474036bf4728d9fa7d23554626';
