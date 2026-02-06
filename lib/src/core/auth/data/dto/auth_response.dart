import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/models/user.dart';

part 'auth_response.freezed.dart';
part 'auth_response.g.dart';

/// Response from refresh token endpoint.
@freezed
sealed class AuthResponse with _$AuthResponse {
  const factory AuthResponse({
    required String message,
    required AuthResponseData data,
  }) = _AuthResponse;

  factory AuthResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseFromJson(json);
}

@freezed
sealed class AuthResponseData with _$AuthResponseData {
  const factory AuthResponseData({
    required String accessToken,
    required String refreshToken,
    required int expiresIn,
    required User user,
  }) = _AuthResponseData;

  factory AuthResponseData.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseDataFromJson(json);
}
