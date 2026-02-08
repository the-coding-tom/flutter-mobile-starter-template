import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/http_client/dio_client.dart';
import '../dto/confirm_reset_password_request.dart';

part 'reset_password_service.g.dart';

@riverpod
ResetPasswordService resetPasswordService(Ref ref) {
  return ResetPasswordService(ref.watch(dioProvider));
}

class ResetPasswordService {
  final Dio _dio;

  ResetPasswordService(this._dio);

  Future<void> confirmResetPassword(ConfirmResetPasswordRequest request) async {
    await _dio.post(
      '/api/v1/auth/confirm-password-reset',
      data: request.toJson(),
    );
  }
}
