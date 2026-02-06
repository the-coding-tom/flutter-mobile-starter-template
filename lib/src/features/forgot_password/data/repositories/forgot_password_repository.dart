import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/error/app_exceptions.dart';
import '../../../../core/error/error_response.dart';
import '../../../../core/types/result.dart';
import '../../domain/exceptions/forgot_password_exceptions.dart';
import '../dto/forgot_password_request.dart';
import '../services/forgot_password_service.dart';

part 'forgot_password_repository.g.dart';

@riverpod
ForgotPasswordRepository forgotPasswordRepository(Ref ref) {
  return ForgotPasswordRepository(ref.watch(forgotPasswordServiceProvider));
}

class ForgotPasswordRepository {
  final ForgotPasswordService _service;

  ForgotPasswordRepository(this._service);

  Future<Result<void>> requestPasswordReset(String email) async {
    try {
      final request = ForgotPasswordRequest(email: email);
      await _service.requestPasswordReset(request);
      return const Result.ok(null);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return const Result.error(UserNotFoundException());
      }
      if (e.response?.statusCode == 429) {
        return const Result.error(TooManyRequestsException());
      }
      return Result.error(_mapDioException(e));
    } catch (e) {
      return Result.error(UnknownException(e.toString()));
    }
  }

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
