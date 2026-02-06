sealed class ChangePasswordException implements Exception {
  final String message;
  const ChangePasswordException(this.message);

  @override
  String toString() => message;
}

class IncorrectPasswordException extends ChangePasswordException {
  const IncorrectPasswordException([String? message])
    : super(message ?? 'Current password is incorrect');
}

class WeakNewPasswordException extends ChangePasswordException {
  const WeakNewPasswordException([String? reason])
    : super(reason ?? 'New password does not meet security requirements');
}
