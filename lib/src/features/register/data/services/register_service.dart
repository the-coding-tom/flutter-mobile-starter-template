import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/http_client/dio_client.dart';
import '../dto/register_request.dart';
import '../dto/register_response.dart';

part 'register_service.g.dart';

@riverpod
RegisterService registerService(Ref ref) {
  return RegisterService(ref.watch(dioProvider));
}

class RegisterService {
  final Dio _dio;

  RegisterService(this._dio);

  Future<RegisterResponse> register(RegisterRequest request) async {
    final response = await _dio.post(
      '/api/v1/auth/signup',
      data: request.toJson(),
    );
    return RegisterResponse.fromJson(response.data);
  }
}
