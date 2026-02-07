import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
sealed class User with _$User {
  const factory User({
    required int id,
    required String email,
    required String name,
    String? photoUrl,
    required bool isEmailVerified,
    required String status,
    bool? totpEnabled,
    bool? mfaEnabled,
    String? firstName,
    String? lastName,
    String? bio,
    String? phone,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
