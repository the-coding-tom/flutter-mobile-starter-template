import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../config/app_config.dart';
import '../../storage/secure_storage/secure_storage_service.dart';
import 'auth_interceptor.dart';

part 'dio_client.g.dart';

@riverpod
Dio dio(Ref ref) {
  final config = AppConfig.current;
  final storage = ref.watch(secureStorageProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: config.baseUrl,
      connectTimeout: config.connectTimeout,
      receiveTimeout: config.receiveTimeout,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  // Add auth interceptor for automatic token handling
  dio.interceptors.add(
    AuthInterceptor(
      storage: storage,
      refreshToken: (refreshToken) async {
        // Use a separate Dio instance for refresh to avoid interceptor loop
        final refreshDio = Dio(BaseOptions(baseUrl: config.baseUrl));
        return refreshDio.post(
          '/api/v1/auth/refresh',
          data: {'refreshToken': refreshToken},
        );
      },
      onAuthFailure: () async {
        // Clear stored credentials on auth failure
        await storage.clearAuthData();
        // Invalidate the provider to trigger rebuild
        ref.invalidateSelf();
      },
    ),
  );

  if (config.isDev) {
    dio.interceptors.add(LogInterceptor(responseBody: true, requestBody: true));
  }

  return dio;
}
