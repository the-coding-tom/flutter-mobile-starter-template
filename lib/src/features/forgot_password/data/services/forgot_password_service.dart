import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/http_client/dio_client.dart';
import '../dto/forgot_password_request.dart';

part 'forgot_password_service.g.dart';

@riverpod
ForgotPasswordService forgotPasswordService(Ref ref) {
  return ForgotPasswordService(ref.watch(dioProvider));
}

class ForgotPasswordService {
  final Dio _dio;

  ForgotPasswordService(this._dio);

  Future<void> requestPasswordReset(ForgotPasswordRequest request) async {
    await _dio.post('/api/v1/auth/reset-password', data: request.toJson());
  }
}
