// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mfa_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MfaSetupResponse _$MfaSetupResponseFromJson(Map<String, dynamic> json) =>
    _MfaSetupResponse(
      message: json['message'] as String,
      data: MfaSetupData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MfaSetupResponseToJson(_MfaSetupResponse instance) =>
    <String, dynamic>{'message': instance.message, 'data': instance.data};

_MfaSetupData _$MfaSetupDataFromJson(Map<String, dynamic> json) =>
    _MfaSetupData(
      qrCode: json['qrCode'] as String,
      manualEntryKey: json['manualEntryKey'] as String,
      issuer: json['issuer'] as String,
      accountName: json['accountName'] as String,
    );

Map<String, dynamic> _$MfaSetupDataToJson(_MfaSetupData instance) =>
    <String, dynamic>{
      'qrCode': instance.qrCode,
      'manualEntryKey': instance.manualEntryKey,
      'issuer': instance.issuer,
      'accountName': instance.accountName,
    };

_MfaVerifyResponse _$MfaVerifyResponseFromJson(Map<String, dynamic> json) =>
    _MfaVerifyResponse(
      message: json['message'] as String,
      data: MfaVerifyData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MfaVerifyResponseToJson(_MfaVerifyResponse instance) =>
    <String, dynamic>{'message': instance.message, 'data': instance.data};

_MfaVerifyData _$MfaVerifyDataFromJson(Map<String, dynamic> json) =>
    _MfaVerifyData(
      backupCodes: (json['backupCodes'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$MfaVerifyDataToJson(_MfaVerifyData instance) =>
    <String, dynamic>{'backupCodes': instance.backupCodes};
