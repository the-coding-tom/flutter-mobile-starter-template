import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../network/http_client/dio_client.dart';
import '../../domain/models/user.dart';
import '../dto/auth_response.dart';

import '../dto/mfa_response.dart';

part 'auth_service.g.dart';

@riverpod
AuthService authService(Ref ref) {
  return AuthService(ref.watch(dioProvider));
}

/// Service for auth API calls (logout, refresh).
class AuthService {
  final Dio _dio;

  AuthService(this._dio);

  Future<void> logout(String refreshToken) async {
    await _dio.post(
      '/api/v1/auth/logout',
      data: {'refreshToken': refreshToken},
    );
  }

  Future<AuthResponse> refreshToken(String refreshToken) async {
    final response = await _dio.post(
      '/api/v1/auth/refresh',
      data: {'refreshToken': refreshToken},
    );
    return AuthResponse.fromJson(response.data);
  }

  Future<MfaSetupResponse> setupMfa() async {
    final response = await _dio.post('/api/v1/auth/mfa/setup');
    return MfaSetupResponse.fromJson(response.data);
  }

  Future<MfaVerifyResponse> verifyMfa(String code) async {
    final response = await _dio.post(
      '/api/v1/auth/mfa/verify',
      data: {'code': code},
    );
    return MfaVerifyResponse.fromJson(response.data);
  }

  Future<void> disableMfa(String code) async {
    await _dio.post('/api/v1/auth/mfa/disable', data: {'code': code});
  }

  Future<AuthResponse> challengeMfa(
    String sessionToken,
    String code,
    bool rememberMe,
  ) async {
    final response = await _dio.post(
      '/api/v1/auth/mfa/challenge',
      data: {
        'sessionToken': sessionToken,
        'code': code,
        'rememberMe': rememberMe,
      },
    );
    return AuthResponse.fromJson(response.data);
  }

  Future<AuthResponse> consumeBackupCode(
    String sessionToken,
    String code,
    bool rememberMe,
  ) async {
    final response = await _dio.post(
      '/api/v1/auth/mfa/backup-codes/consume',
      data: {
        'sessionToken': sessionToken,
        'code': code,
        'rememberMe': rememberMe,
      },
    );
    return AuthResponse.fromJson(response.data);
  }

  Future<User> getProfile() async {
    final response = await _dio.get('/api/v1/profile');
    return User.fromJson(response.data['data']);
  }

  /// Returns OAuth URL for Google sign-in.
  Future<String> getGoogleOAuthUrl() async {
    final response = await _dio.get('/api/v1/auth/google');
    return response.data['data']['url'] as String;
  }

  /// Returns OAuth URL for GitHub sign-in.
  Future<String> getGitHubOAuthUrl() async {
    final response = await _dio.get('/api/v1/auth/github');
    return response.data['data']['url'] as String;
  }

  /// Exchanges OAuth code for tokens. Provider is 'google' or 'github'.
  /// Returns the raw data object: either { accessToken, refreshToken, expiresIn, user }
  /// or { requiresTwoFactor: true, sessionToken } when MFA is enabled.
  Future<Map<String, dynamic>> postOAuthCallback(
    String provider, {
    required String code,
    String? state,
  }) async {
    final path = provider == 'google'
        ? '/api/v1/auth/google/callback'
        : '/api/v1/auth/github/callback';
    final response = await _dio.post(
      path,
      data: {
        'code': code,
        ...?state != null ? {'state': state} : null,
      },
    );
    return response.data['data'] as Map<String, dynamic>;
  }
}
