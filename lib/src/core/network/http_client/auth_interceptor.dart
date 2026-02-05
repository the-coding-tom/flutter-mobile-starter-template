import 'dart:async';
import 'package:dio/dio.dart';
import '../../storage/secure_storage/secure_storage_service.dart';

/// Interceptor that handles authentication:
/// - Adds access token to request headers
/// - Refreshes token on 401 responses
/// - Retries failed requests with new token
class AuthInterceptor extends QueuedInterceptor {
  final SecureStorageService _storage;
  final Future<Response<dynamic>> Function(String refreshToken) _refreshToken;
  final Future<void> Function() _onAuthFailure;

  bool _isRefreshing = false;

  AuthInterceptor({
    required SecureStorageService storage,
    required Future<Response<dynamic>> Function(String refreshToken) refreshToken,
    required Future<void> Function() onAuthFailure,
  })  : _storage = storage,
        _refreshToken = refreshToken,
        _onAuthFailure = onAuthFailure;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Skip auth header for auth endpoints
    final isAuthEndpoint = options.path.contains('/auth/login') ||
        options.path.contains('/auth/refresh') ||
        options.path.contains('/auth/register');

    if (!isAuthEndpoint) {
      final accessToken = await _storage.getAccessToken();
      if (accessToken != null) {
        options.headers['Authorization'] = 'Bearer $accessToken';
      }
    }

    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // Only handle 401 Unauthorized
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    // Skip refresh for auth endpoints
    final isAuthEndpoint = err.requestOptions.path.contains('/auth/login') ||
        err.requestOptions.path.contains('/auth/refresh');

    if (isAuthEndpoint) {
      return handler.next(err);
    }

    // Prevent concurrent refresh attempts
    if (_isRefreshing) {
      return handler.next(err);
    }

    _isRefreshing = true;

    try {
      final refreshToken = await _storage.getRefreshToken();
      if (refreshToken == null) {
        await _onAuthFailure();
        return handler.next(err);
      }

      // Attempt to refresh token
      final response = await _refreshToken(refreshToken);
      final data = response.data as Map<String, dynamic>;

      // Save new tokens
      await Future.wait([
        _storage.saveAccessToken(data['accessToken'] as String),
        _storage.saveRefreshToken(data['refreshToken'] as String),
      ]);

      // Retry original request with new token
      final requestOptions = err.requestOptions;
      requestOptions.headers['Authorization'] = 'Bearer ${data['accessToken']}';

      final dio = Dio(BaseOptions(baseUrl: requestOptions.baseUrl));
      final retryResponse = await dio.fetch(requestOptions);

      return handler.resolve(retryResponse);
    } catch (e) {
      // Refresh failed - clear auth and notify
      await _onAuthFailure();
      return handler.next(err);
    } finally {
      _isRefreshing = false;
    }
  }
}
