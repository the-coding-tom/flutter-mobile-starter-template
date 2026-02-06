// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_password_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(changePasswordService)
final changePasswordServiceProvider = ChangePasswordServiceProvider._();

final class ChangePasswordServiceProvider
    extends
        $FunctionalProvider<
          ChangePasswordService,
          ChangePasswordService,
          ChangePasswordService
        >
    with $Provider<ChangePasswordService> {
  ChangePasswordServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'changePasswordServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$changePasswordServiceHash();

  @$internal
  @override
  $ProviderElement<ChangePasswordService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ChangePasswordService create(Ref ref) {
    return changePasswordService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChangePasswordService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChangePasswordService>(value),
    );
  }
}

String _$changePasswordServiceHash() =>
    r'4e68a0a563cfec906c4a789fff73387dedd7402f';
