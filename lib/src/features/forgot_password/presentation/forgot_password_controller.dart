import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/repositories/forgot_password_repository.dart';
import '../../../core/types/result.dart';

part 'forgot_password_controller.g.dart';

@riverpod
class ForgotPasswordController extends _$ForgotPasswordController {
  @override
  AsyncValue<void> build() {
    return const AsyncValue.data(null);
  }

  Future<bool> requestPasswordReset(String email) async {
    state = const AsyncValue.loading();

    final result = await ref
        .read(forgotPasswordRepositoryProvider)
        .requestPasswordReset(email);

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
