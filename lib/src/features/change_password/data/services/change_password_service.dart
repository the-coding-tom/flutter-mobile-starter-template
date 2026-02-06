import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/http_client/dio_client.dart';
import '../dto/change_password_request.dart';

part 'change_password_service.g.dart';

@riverpod
ChangePasswordService changePasswordService(Ref ref) {
  return ChangePasswordService(ref.watch(dioProvider));
}

class ChangePasswordService {
  final Dio _dio;

  ChangePasswordService(this._dio);

  Future<void> changePassword(ChangePasswordRequest request) async {
    await _dio.patch('/api/v1/auth/change-password', data: request.toJson());
  }
}
