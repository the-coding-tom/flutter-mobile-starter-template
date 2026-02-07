import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/types/result.dart';
import '../domain/models/login_result.dart';
import '../data/repositories/login_repository.dart';

part 'login_controller.g.dart';

@riverpod
class LoginController extends _$LoginController {
  @override
  AsyncValue<LoginResult?> build() {
    return const AsyncValue.data(null);
  }

  /// Attempts to login with the given credentials.
  /// Input validation is handled by the Form in the screen.
  /// This method handles loading state and server errors.
  Future<void> login(
    String email,
    String password, {
    bool rememberMe = false,
  }) async {
    state = const AsyncValue.loading();

    final repository = ref.read(loginRepositoryProvider);
    final result = await repository.login(
      email,
      password,
      rememberMe: rememberMe,
    );

    // Pattern match on Result
    state = switch (result) {
      Ok(value: final loginResult) => AsyncValue.data(loginResult),
      Failure(error: final error) => AsyncValue.error(
        error,
        StackTrace.current,
      ),
    };
  }

  Future<void> verifyMfaChallenge(
    String sessionToken,
    String code,
    bool rememberMe,
  ) async {
    state = const AsyncValue.loading();

    final repository = ref.read(loginRepositoryProvider);
    final result = await repository.challengeMfa(
      sessionToken: sessionToken,
      code: code,
      rememberMe: rememberMe,
    );

    state = switch (result) {
      Ok(value: final user) => AsyncValue.data(LoginResult.success(user)),
      Failure(error: final error) => AsyncValue.error(
        error,
        StackTrace.current,
      ),
    };
  }
}
