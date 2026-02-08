class ConfirmResetPasswordRequest {
  final String token;
  final String newPassword;

  const ConfirmResetPasswordRequest({
    required this.token,
    required this.newPassword,
  });

  Map<String, dynamic> toJson() => {
        'token': token,
        'newPassword': newPassword,
      };
}
