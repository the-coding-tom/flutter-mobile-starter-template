/// Base class for all auth-related exceptions.
sealed class AuthException implements Exception {
  final String message;
  const AuthException(this.message);

  @override
  String toString() => message;
}

/// Thrown when no refresh token is available.
class NoRefreshTokenException extends AuthException {
  const NoRefreshTokenException() : super('No refresh token available');
}

/// Thrown when token refresh fails.
class TokenRefreshException extends AuthException {
  const TokenRefreshException()
      : super('Failed to refresh authentication token');
}

/// Thrown when user session has expired.
class SessionExpiredException extends AuthException {
  const SessionExpiredException()
      : super('Your session has expired. Please log in again');
}

/// Thrown when user is not authenticated.
class NotAuthenticatedException extends AuthException {
  const NotAuthenticatedException() : super('User is not authenticated');
}
