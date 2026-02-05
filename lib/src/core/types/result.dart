/// A Result type for explicit error handling.
///
/// Based on Flutter's official architecture guide:
/// https://docs.flutter.dev/app-architecture/design-patterns/result
///
/// Usage:
/// ```dart
/// Future<Result<User>> login(String email, String password) async {
///   try {
///     final user = await _service.login(email, password);
///     return Result.ok(user);
///   } on DioException catch (e) {
///     return Result.error(InvalidCredentialsException());
///   }
/// }
///
/// // Handling:
/// final result = await repository.login(email, password);
/// switch (result) {
///   case Ok(:final value): // use value
///   case Failure(:final error): // handle error
/// }
/// ```
sealed class Result<T> {
  const Result();

  /// Creates a successful Result containing [value].
  const factory Result.ok(T value) = Ok<T>._;

  /// Creates an error Result containing [error].
  const factory Result.error(Exception error) = Failure<T>._;

  /// Returns true if this is an [Ok] result.
  bool get isOk => this is Ok<T>;

  /// Returns true if this is an [Failure] result.
  bool get isFailure => this is Failure<T>;

  /// Returns the value if [Ok], otherwise returns [defaultValue].
  T getOrElse(T defaultValue) {
    return switch (this) {
      Ok(:final value) => value,
      Failure() => defaultValue,
    };
  }

  /// Returns the value if [Ok], otherwise returns null.
  T? getOrNull() {
    return switch (this) {
      Ok(:final value) => value,
      Failure() => null,
    };
  }

  /// Maps the value if [Ok], otherwise returns the error unchanged.
  Result<R> map<R>(R Function(T value) transform) {
    return switch (this) {
      Ok(:final value) => Result.ok(transform(value)),
      Failure(:final error) => Result.error(error),
    };
  }

  /// Executes [onOk] if successful, [onFailure] if failed.
  R fold<R>({
    required R Function(T value) onOk,
    required R Function(Exception error) onFailure,
  }) {
    return switch (this) {
      Ok(:final value) => onOk(value),
      Failure(:final error) => onFailure(error),
    };
  }
}

/// A successful Result containing a [value].
final class Ok<T> extends Result<T> {
  const Ok._(this.value);

  /// The success value.
  final T value;

  @override
  String toString() => 'Ok($value)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Ok<T> && other.value == value);

  @override
  int get hashCode => value.hashCode;
}

/// An error Result containing an [error].
final class Failure<T> extends Result<T> {
  const Failure._(this.error);

  /// The error exception.
  final Exception error;

  @override
  String toString() => 'Failure($error)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Failure<T> && other.error == error);

  @override
  int get hashCode => error.hashCode;
}
