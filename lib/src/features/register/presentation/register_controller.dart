import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/repositories/register_repository.dart';
import '../../../core/types/result.dart';

part 'register_controller.g.dart';

@riverpod
class RegisterController extends _$RegisterController {
  @override
  AsyncValue<void> build() {
    return const AsyncValue.data(null);
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    state = const AsyncValue.loading();

    final result = await ref
        .read(registerRepositoryProvider)
        .register(name: name, email: email, password: password);

    state = switch (result) {
      Ok() => const AsyncValue.data(null),
      Failure(error: final error) => AsyncValue.error(
        error,
        StackTrace.current,
      ),
    };

    return result.isOk;
  }
}
