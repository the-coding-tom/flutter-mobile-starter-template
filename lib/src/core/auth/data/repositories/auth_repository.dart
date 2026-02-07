import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../error/app_exceptions.dart';
import '../../../error/error_response.dart';
import '../../../storage/secure_storage/secure_storage_service.dart';
import '../../../types/result.dart';
import '../../domain/exceptions/auth_exceptions.dart';
import '../../domain/models/user.dart';
import '../services/auth_service.dart';

part 'auth_repository.g.dart';

@riverpod
AuthRepository authRepository(Ref ref) {
  return AuthRepository(
    ref.watch(authServiceProvider),
    ref.watch(secureStorageProvider),
  );
}

@riverpod
Stream<User?> currentUser(Ref ref) async* {
  final repo = ref.watch(authRepositoryProvider);
  yield repo.currentUser;
  yield* repo.authStateChanges;
}

/// Repository for session management.
/// Acts as the source of truth for auth state.
/// Uses AuthService for API calls and SecureStorageService for persistence.
class AuthRepository {
  final AuthService _authService;
  final SecureStorageService _storage;

  User? _currentUser;
  String? _accessToken;
  String? _refreshToken;
  bool _initialized = false;

  final _authStateController = StreamController<User?>.broadcast();
  Stream<User?> get authStateChanges => _authStateController.stream;

  AuthRepository(this._authService, this._storage);

  User? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get isInitialized => _initialized;
  String? get accessToken => _accessToken;
  String? get refreshToken => _refreshToken;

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
      _accessToken = await _storage.getAccessToken();
      _refreshToken = await _storage.getRefreshToken();
    }
    _initialized = true;
    _authStateController.add(_currentUser);
  }

  /// Sets the session after successful login.
  /// Called by LoginRepository after login succeeds.
  Future<void> setSession({
    required User user,
    required String accessToken,
    required String refreshToken,
  }) async {
    _currentUser = user;
    _accessToken = accessToken;
    _refreshToken = refreshToken;

    await Future.wait([
      _storage.saveAccessToken(accessToken),
      _storage.saveRefreshToken(refreshToken),
      _storage.saveUser(user.toJson()),
    ]);
    _authStateController.add(_currentUser);
  }

  Future<void> setMfaEnabled(bool enabled) async {
    if (_currentUser == null) return;

    // Create new user with updated MFA status
    final updatedUser = _currentUser!.copyWith(
      totpEnabled: enabled,
      mfaEnabled: enabled,
    );
    _currentUser = updatedUser;

    await _storage.saveUser(updatedUser.toJson());
    _authStateController.add(_currentUser);
  }

  Future<Result<void>> logout() async {
    try {
      final storedRefreshToken = await _storage.getRefreshToken();
      if (storedRefreshToken != null) {
        await _authService.logout(storedRefreshToken);
      }
    } catch (_) {
      // Ignore logout API errors - clear local state anyway
    }

    // Clear memory cache
    _currentUser = null;
    _accessToken = null;
    _refreshToken = null;

    // Clear secure storage
    await _storage.clearAuthData();
    _authStateController.add(null);

    return const Result.ok(null);
  }

  Future<Result<void>> refreshSession() async {
    try {
      final storedRefreshToken = await _storage.getRefreshToken();
      if (storedRefreshToken == null) {
        return const Result.error(NoRefreshTokenException());
      }

      final response = await _authService.refreshToken(storedRefreshToken);

      // Update cache
      _currentUser = response.data.user;
      _accessToken = response.data.accessToken;
      _refreshToken = response.data.refreshToken;

      // Update storage
      await Future.wait([
        _storage.saveAccessToken(response.data.accessToken),
        _storage.saveRefreshToken(response.data.refreshToken),
        _storage.saveUser(response.data.user.toJson()),
      ]);
      _authStateController.add(_currentUser);

      return const Result.ok(null);
    } on DioException catch (e) {
      return Result.error(_mapDioException(e));
    } on PlatformException catch (e) {
      return Result.error(StorageException(e.message ?? 'Storage error'));
    } catch (e) {
      return Result.error(UnknownException(e.toString()));
    }
  }

  Future<void> clearSession() async {
    _currentUser = null;
    _accessToken = null;
    _refreshToken = null;
    await _storage.clearAuthData();
    _authStateController.add(null);
  }

  Future<Result<User>> getProfile() async {
    try {
      final user = await _authService.getProfile();

      _currentUser = user;
      await _storage.saveUser(user.toJson());
      _authStateController.add(_currentUser);

      return Result.ok(user);
    } on DioException catch (e) {
      return Result.error(_mapDioException(e));
    } catch (e) {
      return Result.error(UnknownException(e.toString()));
    }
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
