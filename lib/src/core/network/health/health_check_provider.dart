import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../http_client/dio_client.dart';

part 'health_check_provider.g.dart';

enum HealthStatus { healthy, unhealthy, checking }

@riverpod
class HealthCheck extends _$HealthCheck {
  Timer? _timer;
  static const _pollInterval = Duration(seconds: 30);

  @override
  HealthStatus build() {
    _startPolling();

    ref.onDispose(() {
      _timer?.cancel();
    });

    // Initial check
    _checkHealth();

    return HealthStatus.checking;
  }

  void _startPolling() {
    _timer = Timer.periodic(_pollInterval, (_) {
      _checkHealth();
    });
  }

  Future<void> _checkHealth() async {
    state = HealthStatus.checking;

    try {
      final dio = ref.read(dioProvider);
      final response = await dio.get('/api/v1/health');

      if (response.statusCode == 200) {
        state = HealthStatus.healthy;
      } else {
        state = HealthStatus.unhealthy;
      }
    } catch (e) {
      state = HealthStatus.unhealthy;
    }
  }

  /// Manually trigger a health check
  Future<void> refresh() async {
    await _checkHealth();
  }

  /// Update polling interval (restarts the timer)
  void setPollingInterval(Duration interval) {
    _timer?.cancel();
    _timer = Timer.periodic(interval, (_) {
      _checkHealth();
    });
  }

  /// Stop polling
  void stopPolling() {
    _timer?.cancel();
    _timer = null;
  }

  /// Resume polling
  void resumePolling() {
    if (_timer == null) {
      _startPolling();
    }
  }
}
