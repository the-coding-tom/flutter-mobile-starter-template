// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(registerService)
final registerServiceProvider = RegisterServiceProvider._();

final class RegisterServiceProvider
    extends
        $FunctionalProvider<RegisterService, RegisterService, RegisterService>
    with $Provider<RegisterService> {
  RegisterServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'registerServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$registerServiceHash();

  @$internal
  @override
  $ProviderElement<RegisterService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RegisterService create(Ref ref) {
    return registerService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RegisterService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RegisterService>(value),
    );
  }
}

String _$registerServiceHash() => r'3b71ef946cea88e9481ecc4913f6c63c3c143118';
