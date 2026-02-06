sealed class ForgotPasswordException implements Exception {
  final String message;
  const ForgotPasswordException(this.message);

  @override
  String toString() => message;
}

class UserNotFoundException extends ForgotPasswordException {
  const UserNotFoundException([String? message])
    : super(message ?? 'No user found with this email');
}

class TooManyRequestsException extends ForgotPasswordException {
  const TooManyRequestsException([String? message])
    : super(message ?? 'Too many requests. Please try again later.');
}
