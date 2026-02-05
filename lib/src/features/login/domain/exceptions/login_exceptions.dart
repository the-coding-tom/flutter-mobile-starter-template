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
  const InvalidCredentialsException() : super('Invalid email or password');
}

/// Thrown when no refresh token is available.
class NoRefreshTokenException extends LoginException {
  const NoRefreshTokenException() : super('No refresh token available');
}

/// Thrown when token refresh fails.
class TokenRefreshException extends LoginException {
  const TokenRefreshException()
      : super('Failed to refresh authentication token');
}

/// Thrown when user session has expired.
class SessionExpiredException extends LoginException {
  const SessionExpiredException()
      : super('Your session has expired. Please log in again');
}

/// Thrown when user is not authenticated.
class NotAuthenticatedException extends LoginException {
  const NotAuthenticatedException() : super('User is not authenticated');
}
