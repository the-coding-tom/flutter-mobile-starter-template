/// Base class for all register-related exceptions.
sealed class RegisterException implements Exception {
  final String message;
  const RegisterException(this.message);

  @override
  String toString() => message;
}

/// Thrown when the email is already registered.
class EmailAlreadyInUseException extends RegisterException {
  const EmailAlreadyInUseException([String? message])
    : super(message ?? 'Email is already in use');
}

/// Thrown when the password checks fail.
class WeakPasswordException extends RegisterException {
  const WeakPasswordException([String? reason])
    : super(reason ?? 'Password is too weak');
}
