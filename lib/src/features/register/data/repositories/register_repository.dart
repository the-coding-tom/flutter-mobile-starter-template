import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/error/app_exceptions.dart';
import '../../../../core/error/error_response.dart';
import '../../../../core/types/result.dart';
import '../dto/register_request.dart';
import '../dto/register_response.dart';
import '../services/register_service.dart';
import '../../domain/exceptions/register_exceptions.dart';

part 'register_repository.g.dart';

@riverpod
RegisterRepository registerRepository(Ref ref) {
  return RegisterRepository(ref.watch(registerServiceProvider));
}

class RegisterRepository {
  final RegisterService _registerService;

  RegisterRepository(this._registerService);

  Future<Result<RegisterResponse>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final request = RegisterRequest(
        name: name,
        email: email,
        password: password,
      );
      final response = await _registerService.register(request);
      return Result.ok(response);
    } on DioException catch (e) {
      if (e.response?.statusCode == 409) {
        return const Result.error(EmailAlreadyInUseException());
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
