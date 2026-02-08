// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reset_password_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(resetPasswordService)
final resetPasswordServiceProvider = ResetPasswordServiceProvider._();

final class ResetPasswordServiceProvider
    extends
        $FunctionalProvider<
          ResetPasswordService,
          ResetPasswordService,
          ResetPasswordService
        >
    with $Provider<ResetPasswordService> {
  ResetPasswordServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'resetPasswordServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$resetPasswordServiceHash();

  @$internal
  @override
  $ProviderElement<ResetPasswordService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ResetPasswordService create(Ref ref) {
    return resetPasswordService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ResetPasswordService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ResetPasswordService>(value),
    );
  }
}

String _$resetPasswordServiceHash() =>
    r'4aa00803b6741a8f81a792a0dc4df21376cfa2d5';
