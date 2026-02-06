/// Base class for all application exceptions.
sealed class AppException implements Exception {
  final String message;
  const AppException(this.message);

  @override
  String toString() => message;
}

/// Network-related exceptions.
class NetworkException extends AppException {
  const NetworkException([super.message = 'No internet connection']);
}

/// Server-side errors (5xx).
class ServerException extends AppException {
  final int? statusCode;
  const ServerException([super.message = 'Server error. Please try again later.', this.statusCode]);
}

/// API returned an unexpected response.
class ApiException extends AppException {
  final int? statusCode;
  final String? errorCode;
  const ApiException(super.message, [this.statusCode, this.errorCode]);
}

/// Request timeout.
class TimeoutException extends AppException {
  const TimeoutException([super.message = 'Request timed out. Please try again.']);
}

/// Local storage error.
class StorageException extends AppException {
  const StorageException([super.message = 'Storage error']);
}

/// Unknown/unexpected error.
class UnknownException extends AppException {
  const UnknownException([super.message = 'An unexpected error occurred']);
}
