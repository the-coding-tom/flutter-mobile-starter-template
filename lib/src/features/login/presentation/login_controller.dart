import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/types/result.dart';
import '../domain/models/login_result.dart';
import '../data/repositories/login_repository.dart';

part 'login_controller.g.dart';

@riverpod
class LoginController extends _$LoginController {
  @override
  LoginState build() {
    return const LoginState();
  }

  /// Attempts to login with the given credentials.
  /// Input validation is handled by the Form in the screen.
  /// This method handles loading state and server errors.
  Future<void> login(
    String email,
    String password, {
    bool rememberMe = false,
  }) async {
    state = state.copyWith(
      currentLoadingMethod: LoginMethod.email,
      loginStatus: const AsyncValue.loading(),
    );

    final repository = ref.read(loginRepositoryProvider);
    final result = await repository.login(
      email,
      password,
      rememberMe: rememberMe,
    );

    // Pattern match on Result
    switch (result) {
      case Ok(value: final loginResult):
        state = state.copyWith(
          currentLoadingMethod: null,
          loginStatus: AsyncValue.data(loginResult),
        );
      case Failure(error: final error):
        state = state.copyWith(
          currentLoadingMethod: null,
          loginStatus: AsyncValue.error(error, StackTrace.current),
        );
    }
  }

  Future<void> verifyMfaChallenge(
    String sessionToken,
    String code,
    bool rememberMe,
  ) async {
    state = state.copyWith(
      currentLoadingMethod: LoginMethod.mfa,
      loginStatus: const AsyncValue.loading(),
    );

    final repository = ref.read(loginRepositoryProvider);
    final result = await repository.challengeMfa(
      sessionToken: sessionToken,
      code: code,
      rememberMe: rememberMe,
    );

    switch (result) {
      case Ok(value: final user):
        state = state.copyWith(
          currentLoadingMethod: null,
          loginStatus: AsyncValue.data(LoginResult.success(user)),
        );
      case Failure(error: final error):
        state = state.copyWith(
          currentLoadingMethod: null,
          loginStatus: AsyncValue.error(error, StackTrace.current),
        );
    }
  }

  Future<void> consumeBackupCode(
    String sessionToken,
    String code,
    bool rememberMe,
  ) async {
    state = state.copyWith(
      currentLoadingMethod: LoginMethod.backupCode,
      loginStatus: const AsyncValue.loading(),
    );

    final repository = ref.read(loginRepositoryProvider);
    final result = await repository.consumeBackupCode(
      sessionToken: sessionToken,
      code: code,
      rememberMe: rememberMe,
    );

    switch (result) {
      case Ok(value: final user):
        state = state.copyWith(
          currentLoadingMethod: null,
          loginStatus: AsyncValue.data(LoginResult.success(user)),
        );
      case Failure(error: final error):
        state = state.copyWith(
          currentLoadingMethod: null,
          loginStatus: AsyncValue.error(error, StackTrace.current),
        );
    }
  }

  /// OAuth login with Google or GitHub.
  Future<void> loginWithOAuth(LoginMethod provider) async {
    state = state.copyWith(
      currentLoadingMethod: provider,
      loginStatus: const AsyncValue.loading(),
    );

    // Map enum to string provider name expected by repository
    final providerName = provider == LoginMethod.google ? 'google' : 'github';

    final repository = ref.read(loginRepositoryProvider);
    final result = await repository.loginWithOAuth(providerName);

    switch (result) {
      case Ok(value: final loginResult):
        state = state.copyWith(
          currentLoadingMethod: null,
          loginStatus: AsyncValue.data(loginResult),
        );
      case Failure(error: final error):
        state = state.copyWith(
          currentLoadingMethod: null,
          loginStatus: AsyncValue.error(error, StackTrace.current),
        );
    }
  }
}

enum LoginMethod { email, google, github, mfa, backupCode }

class LoginState {
  final LoginMethod? currentLoadingMethod;
  final AsyncValue<LoginResult?> loginStatus;

  const LoginState({
    this.currentLoadingMethod,
    this.loginStatus = const AsyncValue.data(null),
  });

  bool get isLoading => loginStatus.isLoading;
  bool get hasError => loginStatus.hasError;
  Object? get error => loginStatus.error;
  LoginResult? get value => loginStatus.value;

  bool isLoadingMethod(LoginMethod method) {
    return isLoading && currentLoadingMethod == method;
  }

  LoginState copyWith({
    LoginMethod? currentLoadingMethod,
    AsyncValue<LoginResult?>? loginStatus,
  }) {
    return LoginState(
      currentLoadingMethod: currentLoadingMethod,
      loginStatus: loginStatus ?? this.loginStatus,
    );
  }
}
