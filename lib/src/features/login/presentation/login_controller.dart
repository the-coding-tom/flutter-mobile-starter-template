import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/auth/domain/models/user.dart';
import '../../../core/types/result.dart';
import '../data/repositories/login_repository.dart';

part 'login_controller.g.dart';

@riverpod
class LoginController extends _$LoginController {
  @override
  AsyncValue<User?> build() {
    return const AsyncValue.data(null);
  }

  /// Attempts to login with the given credentials.
  /// Input validation is handled by the Form in the screen.
  /// This method handles loading state and server errors.
  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();

    final repository = ref.read(loginRepositoryProvider);
    final result = await repository.login(email, password);

    // Pattern match on Result
    state = switch (result) {
      Ok(value: final user) => AsyncValue.data(user),
      Failure(error: final error) => AsyncValue.error(
        error,
        StackTrace.current,
      ),
    };
  }
}
