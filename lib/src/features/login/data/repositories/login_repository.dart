import 'package:dio/dio.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/auth/data/repositories/auth_repository.dart';
import '../../../../core/auth/data/services/auth_service.dart';
import '../../../../core/config/app_config.dart';
import '../../../../core/error/app_exceptions.dart';
import '../../../../core/error/error_response.dart';
import '../../../../core/types/result.dart';
import '../../../../core/auth/domain/models/user.dart';

import '../dto/login_request.dart';
import '../services/login_service.dart';
import '../../domain/models/login_result.dart';

part 'login_repository.g.dart';

@riverpod
LoginRepository loginRepository(Ref ref) {
  return LoginRepository(
    ref.watch(loginServiceProvider),
    ref.watch(authServiceProvider),
    ref.watch(authRepositoryProvider),
  );
}

/// Repository for login operations.
/// Delegates session management to AuthRepository.
class LoginRepository {
  final LoginService _loginService;
  final AuthService _authService;
  final AuthRepository _authRepository;

  LoginRepository(this._loginService, this._authService, this._authRepository);

  /// OAuth login with Google or GitHub. Opens browser, captures callback, exchanges code.
  Future<Result<LoginResult>> loginWithOAuth(String provider) async {
    try {
      final oauthUrl = provider == 'google'
          ? await _authService.getGoogleOAuthUrl()
          : await _authService.getGitHubOAuthUrl();

      final config = AppConfig.current;
      final callbackUri = Uri.parse(config.oauthCallbackUrl);

      final result = await FlutterWebAuth2.authenticate(
        url: oauthUrl,
        callbackUrlScheme: 'https',
        options: FlutterWebAuth2Options(
          httpsHost: callbackUri.host,
          httpsPath: callbackUri.path,
        ),
      );

      final callbackUrl = Uri.parse(result);
      final code = callbackUrl.queryParameters['code'];
      final state = callbackUrl.queryParameters['state'];

      if (code == null || code.isEmpty) {
        return const Result.error(
          ApiException('OAuth failed: no authorization code received'),
        );
      }

      final data = await _authService.postOAuthCallback(
        provider,
        code: code,
        state: state,
      );

      if (data['requiresTwoFactor'] == true) {
        return Result.ok(
          LoginResult.mfaRequired(
            sessionToken: data['sessionToken'] as String,
            rememberMe: true,
          ),
        );
      }

      await _authRepository.setSession(
        user: User.fromJson(data['user'] as Map<String, dynamic>),
        accessToken: data['accessToken'] as String,
        refreshToken: data['refreshToken'] as String,
      );

      return Result.ok(
        LoginResult.success(
          User.fromJson(data['user'] as Map<String, dynamic>),
        ),
      );
    } on DioException catch (e) {
      return Result.error(_mapDioException(e));
    } catch (e) {
      return Result.error(UnknownException(e.toString()));
    }
  }

  Future<Result<LoginResult>> login(
    String email,
    String password, {
    bool rememberMe = false,
  }) async {
    try {
      final request = LoginRequest(
        email: email,
        password: password,
        rememberMe: rememberMe,
      );
      final response = await _loginService.login(request);

      if (response.data.requiresTwoFactor == true) {
        return Result.ok(
          LoginResult.mfaRequired(
            sessionToken: response.data.sessionToken!,
            rememberMe: rememberMe,
          ),
        );
      }

      // Delegate session storage to AuthRepository
      await _authRepository.setSession(
        user: response.data.user!,
        accessToken: response.data.accessToken!,
        refreshToken: response.data.refreshToken!,
      );

      return Result.ok(LoginResult.success(response.data.user!));
    } on DioException catch (e) {
      return Result.error(_mapDioException(e));
    } catch (e) {
      return Result.error(UnknownException(e.toString()));
    }
  }

  Future<Result<User>> challengeMfa({
    required String sessionToken,
    required String code,
    required bool rememberMe,
  }) async {
    try {
      final response = await _authService.challengeMfa(
        sessionToken,
        code,
        rememberMe,
      );

      await _authRepository.setSession(
        user: response.data.user,
        accessToken: response.data.accessToken,
        refreshToken: response.data.refreshToken,
      );

      return Result.ok(response.data.user);
    } on DioException catch (e) {
      return Result.error(_mapDioException(e));
    } catch (e) {
      return Result.error(UnknownException(e.toString()));
    }
  }

  Future<Result<User>> consumeBackupCode({
    required String sessionToken,
    required String code,
    required bool rememberMe,
  }) async {
    try {
      final response = await _authService.consumeBackupCode(
        sessionToken,
        code,
        rememberMe,
      );

      await _authRepository.setSession(
        user: response.data.user,
        accessToken: response.data.accessToken,
        refreshToken: response.data.refreshToken,
      );

      return Result.ok(response.data.user);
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
