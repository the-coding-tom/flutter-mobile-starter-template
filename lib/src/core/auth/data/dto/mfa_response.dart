import 'package:freezed_annotation/freezed_annotation.dart';

part 'mfa_response.freezed.dart';
part 'mfa_response.g.dart';

@freezed
sealed class MfaSetupResponse with _$MfaSetupResponse {
  const factory MfaSetupResponse({
    required String message,
    required MfaSetupData data,
  }) = _MfaSetupResponse;

  factory MfaSetupResponse.fromJson(Map<String, dynamic> json) =>
      _$MfaSetupResponseFromJson(json);
}

@freezed
sealed class MfaSetupData with _$MfaSetupData {
  const factory MfaSetupData({
    required String qrCode,
    required String manualEntryKey,
    required String issuer,
    required String accountName,
  }) = _MfaSetupData;

  factory MfaSetupData.fromJson(Map<String, dynamic> json) =>
      _$MfaSetupDataFromJson(json);
}

@freezed
sealed class MfaVerifyResponse with _$MfaVerifyResponse {
  const factory MfaVerifyResponse({
    required String message,
    required MfaVerifyData data,
  }) = _MfaVerifyResponse;

  factory MfaVerifyResponse.fromJson(Map<String, dynamic> json) =>
      _$MfaVerifyResponseFromJson(json);
}

@freezed
sealed class MfaVerifyData with _$MfaVerifyData {
  const factory MfaVerifyData({required List<String> backupCodes}) =
      _MfaVerifyData;

  factory MfaVerifyData.fromJson(Map<String, dynamic> json) =>
      _$MfaVerifyDataFromJson(json);
}
