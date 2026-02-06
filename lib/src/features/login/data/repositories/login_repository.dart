import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/error/app_exceptions.dart';
import '../../../../core/error/error_response.dart';
import '../../../../core/types/result.dart';
import '../../../../core/storage/secure_storage/secure_storage_service.dart';
import '../../domain/exceptions/login_exceptions.dart';
import '../../domain/models/user.dart';
import '../dto/login_request.dart';
import '../dto/login_response.dart';
import '../services/login_service.dart';

part 'login_repository.g.dart';

@riverpod
LoginRepository loginRepository(Ref ref) {
  return LoginRepository(
    ref.watch(loginServiceProvider),
    ref.watch(secureStorageProvider),
  );
}

/// Repository for login and session management.
/// Acts as the source of truth for login state.
/// Uses LoginService for API calls and SecureStorageService for persistence.
class LoginRepository {
  final LoginService _loginService;
  final SecureStorageService _storage;

  LoginResponse? _cachedLoginResponse;
  User? _currentUser;
  bool _initialized = false;

  LoginRepository(this._loginService, this._storage);

  User? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get isInitialized => _initialized;
  String? get accessToken => _cachedLoginResponse?.data.accessToken;
  String? get refreshToken => _cachedLoginResponse?.data.refreshToken;

  /// Initialize auth state from secure storage.
  /// Call this on app startup.
  Future<void> initialize() async {
    if (_initialized) return;

    final hasCredentials = await _storage.hasStoredCredentials();
    if (hasCredentials) {
      final userJson = await _storage.getUser();
      if (userJson != null) {
        _currentUser = User.fromJson(userJson);
      }
    }
    _initialized = true;
  }

  Future<Result<User>> login(String email, String password) async {
    try {
      final request = LoginRequest(email: email, password: password);
      final response = await _loginService.login(request);

      // Cache in memory
      _cachedLoginResponse = response;
      _currentUser = response.data.user;

      // Persist to secure storage
      await Future.wait([
        _storage.saveAccessToken(response.data.accessToken),
        _storage.saveRefreshToken(response.data.refreshToken),
        _storage.saveUser(response.data.user.toJson()),
      ]);

      return Result.ok(response.data.user);
    } on DioException catch (e) {
      // 401 during login specifically means invalid credentials
      if (e.response?.statusCode == 401) {
        return const Result.error(InvalidCredentialsException());
      }
      return Result.error(_mapDioException(e));
    } on PlatformException catch (e) {
      return Result.error(StorageException(e.message ?? 'Storage error'));
    } catch (e) {
      return Result.error(UnknownException(e.toString()));
    }
  }

  Future<Result<void>> logout() async {
    try {
      final storedRefreshToken = await _storage.getRefreshToken();
      if (storedRefreshToken != null) {
        await _loginService.logout(storedRefreshToken);
      }
    } catch (_) {
      // Ignore logout API errors - clear local state anyway
    }

    // Clear memory cache
    _cachedLoginResponse = null;
    _currentUser = null;

    // Clear secure storage
    await _storage.clearAuthData();

    return const Result.ok(null);
  }

  Future<Result<void>> refreshSession() async {
    try {
      final storedRefreshToken = await _storage.getRefreshToken();
      if (storedRefreshToken == null) {
        return const Result.error(NoRefreshTokenException());
      }

      final response = await _loginService.refreshToken(storedRefreshToken);

      // Update cache
      _cachedLoginResponse = response;
      _currentUser = response.data.user;

      // Update storage
      await Future.wait([
        _storage.saveAccessToken(response.data.accessToken),
        _storage.saveRefreshToken(response.data.refreshToken),
        _storage.saveUser(response.data.user.toJson()),
      ]);

      return const Result.ok(null);
    } on DioException catch (e) {
      // 401 during refresh means session expired / token revoked
      if (e.response?.statusCode == 401) {
        return const Result.error(SessionExpiredException());
      }
      return Result.error(_mapDioException(e));
    } on PlatformException catch (e) {
      return Result.error(StorageException(e.message ?? 'Storage error'));
    } catch (e) {
      return Result.error(UnknownException(e.toString()));
    }
  }

  Future<void> clearCache() async {
    _cachedLoginResponse = null;
    _currentUser = null;
    await _storage.clearAuthData();
  }

  /// Maps Dio exceptions to typed app exceptions.
  Exception _mapDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout ||
           DioExceptionType.sendTimeout ||
           DioExceptionType.receiveTimeout:
        return const TimeoutException();
      case DioExceptionType.connectionError:
        return const NetworkException();
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        final data = e.response?.data;

        String? message;
        String? errorCode;

        if (data is Map<String, dynamic>) {
          try {
            final errorResponse = ErrorResponse.fromJson(data);
            message = errorResponse.message;
            errorCode = errorResponse.errorCode;
          } catch (_) {
            message = data['message'] as String?;
          }
        }

        if (statusCode != null && statusCode >= 500) {
          return ServerException(message ?? 'Server error', statusCode);
        }
        // Return ApiException with status code and errorCode - caller decides meaning
        // 401 during login = invalid credentials
        // 401 during authenticated request = session expired
        return ApiException(message ?? 'Request failed', statusCode, errorCode);
      case DioExceptionType.cancel:
        return const ApiException('Request cancelled');
      case DioExceptionType.badCertificate:
        return const NetworkException('Certificate error');
      case DioExceptionType.unknown:
        return UnknownException(e.message ?? 'Unknown error');
    }
  }
}
