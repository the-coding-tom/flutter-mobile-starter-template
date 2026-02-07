import 'dart:async';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/auth/data/dto/mfa_response.dart';
import '../../../../core/auth/data/repositories/auth_repository.dart';
import '../../../../core/auth/data/services/auth_service.dart';
import '../../../../core/error/app_exceptions.dart';
import '../../../../core/error/error_response.dart';
import '../../../../core/types/result.dart';

part 'security_repository.g.dart';

@riverpod
SecurityRepository securityRepository(Ref ref) {
  return SecurityRepository(
    ref.watch(authServiceProvider),
    ref.watch(authRepositoryProvider),
  );
}

class SecurityRepository {
  final AuthService _authService;
  final AuthRepository _authRepository; // Need to update user state

  SecurityRepository(this._authService, this._authRepository);

  Future<Result<MfaSetupResponse>> setupMfa() async {
    try {
      final response = await _authService.setupMfa();
      return Result.ok(response);
    } on DioException catch (e) {
      return Result.error(_mapDioException(e));
    } catch (e) {
      return Result.error(UnknownException(e.toString()));
    }
  }

  Future<Result<MfaVerifyResponse>> verifyMfa(String code) async {
    try {
      final response = await _authService.verifyMfa(code);

      // Update local user state
      await _authRepository.setMfaEnabled(true);

      return Result.ok(response);
    } on DioException catch (e) {
      return Result.error(_mapDioException(e));
    } catch (e) {
      return Result.error(UnknownException(e.toString()));
    }
  }

  Future<Result<void>> disableMfa(String code) async {
    try {
      await _authService.disableMfa(code);

      // Update local user state
      await _authRepository.setMfaEnabled(false);

      return const Result.ok(null);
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
