import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/auth/domain/models/user.dart';

part 'login_result.freezed.dart';

@freezed
sealed class LoginResult with _$LoginResult {
  const factory LoginResult.success(User user) = LoginSuccess;
  const factory LoginResult.mfaRequired({
    required String sessionToken,
    required bool rememberMe,
  }) = LoginMfaRequired;
}
