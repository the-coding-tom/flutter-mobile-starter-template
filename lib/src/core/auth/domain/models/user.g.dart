// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_User _$UserFromJson(Map<String, dynamic> json) => _User(
  id: (json['id'] as num).toInt(),
  email: json['email'] as String,
  name: json['name'] as String,
  photoUrl: json['photoUrl'] as String?,
  isEmailVerified: json['isEmailVerified'] as bool,
  status: json['status'] as String,
  totpEnabled: json['totpEnabled'] as bool?,
  mfaEnabled: json['mfaEnabled'] as bool?,
  firstName: json['firstName'] as String?,
  lastName: json['lastName'] as String?,
  bio: json['bio'] as String?,
  phone: json['phone'] as String?,
);

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'name': instance.name,
  'photoUrl': instance.photoUrl,
  'isEmailVerified': instance.isEmailVerified,
  'status': instance.status,
  'totpEnabled': instance.totpEnabled,
  'mfaEnabled': instance.mfaEnabled,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'bio': instance.bio,
  'phone': instance.phone,
};
