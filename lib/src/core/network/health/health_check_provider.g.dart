// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_check_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HealthCheck)
final healthCheckProvider = HealthCheckProvider._();

final class HealthCheckProvider
    extends $NotifierProvider<HealthCheck, HealthStatus> {
  HealthCheckProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'healthCheckProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$healthCheckHash();

  @$internal
  @override
  HealthCheck create() => HealthCheck();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HealthStatus value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HealthStatus>(value),
    );
  }
}

String _$healthCheckHash() => r'5a7a56d3c930c690e5749587d5b19fcd3fb754d1';

abstract class _$HealthCheck extends $Notifier<HealthStatus> {
  HealthStatus build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<HealthStatus, HealthStatus>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<HealthStatus, HealthStatus>,
              HealthStatus,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
