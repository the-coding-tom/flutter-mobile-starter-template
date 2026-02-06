/// Base class for all login-related exceptions.
sealed class LoginException implements Exception {
  final String message;
  const LoginException(this.message);

  @override
  String toString() => message;
}

/// Thrown when email format is invalid.
class InvalidEmailException extends LoginException {
  const InvalidEmailException() : super('Invalid email format');
}

/// Thrown when password doesn't meet requirements.
class InvalidPasswordException extends LoginException {
  final String? reason;
  InvalidPasswordException([this.reason]) : super(reason ?? 'Invalid password');
}

/// Thrown when login credentials are incorrect.
class InvalidCredentialsException extends LoginException {
  const InvalidCredentialsException([String? message])
    : super(message ?? 'Invalid email or password');
}
