// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RegisterResponse _$RegisterResponseFromJson(Map<String, dynamic> json) =>
    _RegisterResponse(
      message: json['message'] as String,
      data: RegisterResponseData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RegisterResponseToJson(_RegisterResponse instance) =>
    <String, dynamic>{'message': instance.message, 'data': instance.data};

_RegisterResponseData _$RegisterResponseDataFromJson(
  Map<String, dynamic> json,
) => _RegisterResponseData(
  email: json['email'] as String,
  verificationRequired: json['verificationRequired'] as bool,
);

Map<String, dynamic> _$RegisterResponseDataToJson(
  _RegisterResponseData instance,
) => <String, dynamic>{
  'email': instance.email,
  'verificationRequired': instance.verificationRequired,
};
