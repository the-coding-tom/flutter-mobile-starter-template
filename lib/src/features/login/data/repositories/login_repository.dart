import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/auth/data/repositories/auth_repository.dart';
import '../../../../core/auth/domain/models/user.dart';
import '../../../../core/error/app_exceptions.dart';
import '../../../../core/error/error_response.dart';
import '../../../../core/types/result.dart';
import '../../domain/exceptions/login_exceptions.dart';
import '../dto/login_request.dart';
import '../services/login_service.dart';

part 'login_repository.g.dart';

@riverpod
LoginRepository loginRepository(Ref ref) {
  return LoginRepository(
    ref.watch(loginServiceProvider),
    ref.watch(authRepositoryProvider),
  );
}

/// Repository for login operations.
/// Delegates session management to AuthRepository.
class LoginRepository {
  final LoginService _loginService;
  final AuthRepository _authRepository;

  LoginRepository(this._loginService, this._authRepository);

  Future<Result<User>> login(String email, String password) async {
    try {
      final request = LoginRequest(email: email, password: password);
      final response = await _loginService.login(request);

      // Delegate session storage to AuthRepository
      await _authRepository.setSession(
        user: response.data.user,
        accessToken: response.data.accessToken,
        refreshToken: response.data.refreshToken,
      );

      return Result.ok(response.data.user);
    } on DioException catch (e) {
      // 401 during login specifically means invalid credentials
      if (e.response?.statusCode == 401) {
        return const Result.error(InvalidCredentialsException());
      }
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
