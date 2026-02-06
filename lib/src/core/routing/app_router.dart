import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../auth/data/repositories/auth_repository.dart';
import '../../features/login/presentation/login_screen.dart';
import '../../features/home/presentation/home_screen.dart';

part 'app_router.g.dart';

/// Routes that don't require authentication.
const publicRoutes = {'/login'};

@riverpod
GoRouter goRouter(Ref ref) {
  final authRepository = ref.watch(authRepositoryProvider);

  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final isLoggedIn = authRepository.isLoggedIn;
      final isPublicRoute = publicRoutes.contains(state.matchedLocation);

      // Not logged in + accessing protected route -> redirect to login
      if (!isLoggedIn && !isPublicRoute) {
        return '/login';
      }

      // Logged in + on login page -> redirect to home
      if (isLoggedIn && state.matchedLocation == '/login') {
        return '/';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
    ],
  );
}
