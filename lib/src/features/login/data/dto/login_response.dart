import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/auth/domain/models/user.dart';

part 'login_response.freezed.dart';
part 'login_response.g.dart';

@freezed
sealed class LoginResponse with _$LoginResponse {
  const factory LoginResponse({
    required String message,
    required LoginResponseData data,
  }) = _LoginResponse;

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);
}

@freezed
sealed class LoginResponseData with _$LoginResponseData {
  const factory LoginResponseData({
    String? accessToken,
    String? refreshToken,
    int? expiresIn,
    User? user,
    bool? requiresTwoFactor,
    String? sessionToken,
  }) = _LoginResponseData;

  factory LoginResponseData.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseDataFromJson(json);
}
