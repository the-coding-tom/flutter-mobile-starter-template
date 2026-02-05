import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/http_client/dio_client.dart';
import '../dto/login_request.dart';
import '../dto/login_response.dart';

part 'login_service.g.dart';

@riverpod
LoginService loginService(Ref ref) {
  return LoginService(ref.watch(dioProvider));
}

/// Service for login API calls.
/// Handles raw HTTP requests to the login/logout/refresh endpoints.
class LoginService {
  final Dio _dio;

  LoginService(this._dio);

  Future<LoginResponse> login(LoginRequest request) async {
    final response = await _dio.post(
      '/api/v1/auth/login',
      data: request.toJson(),
    );
    return LoginResponse.fromJson(response.data);
  }

  Future<void> logout(String refreshToken) async {
    await _dio.post(
      '/api/v1/auth/logout',
      data: {'refreshToken': refreshToken},
    );
  }

  Future<LoginResponse> refreshToken(String refreshToken) async {
    final response = await _dio.post(
      '/api/v1/auth/refresh',
      data: {'refreshToken': refreshToken},
    );
    return LoginResponse.fromJson(response.data);
  }
}
