// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forgot_password_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(forgotPasswordService)
final forgotPasswordServiceProvider = ForgotPasswordServiceProvider._();

final class ForgotPasswordServiceProvider
    extends
        $FunctionalProvider<
          ForgotPasswordService,
          ForgotPasswordService,
          ForgotPasswordService
        >
    with $Provider<ForgotPasswordService> {
  ForgotPasswordServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'forgotPasswordServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$forgotPasswordServiceHash();

  @$internal
  @override
  $ProviderElement<ForgotPasswordService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ForgotPasswordService create(Ref ref) {
    return forgotPasswordService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ForgotPasswordService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ForgotPasswordService>(value),
    );
  }
}

String _$forgotPasswordServiceHash() =>
    r'd17977f575c7975729e48e4bf26270be13bcbb91';
