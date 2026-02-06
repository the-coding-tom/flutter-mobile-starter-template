import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../auth/data/repositories/auth_repository.dart';
import '../../features/login/presentation/login_screen.dart';
import '../../features/register/presentation/register_screen.dart';
import '../../features/register/presentation/register_success_screen.dart';
import '../../features/forgot_password/presentation/forgot_password_screen.dart';
import '../../features/forgot_password/presentation/forgot_password_sent_screen.dart';
import '../../features/reset_password/presentation/reset_password_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/change_password/presentation/change_password_screen.dart';

import '../../features/splash/presentation/splash_screen.dart';

part 'app_router.g.dart';

/// Routes that don't require authentication.
const publicRoutes = {
  '/splash',
  '/login',
  '/register',
  '/forgot-password',
  '/reset-password',
  '/register/success',
  '/forgot-password/sent',
};

@riverpod
GoRouter goRouter(Ref ref) {
  final authRepository = ref.watch(authRepositoryProvider);

  return GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      final isLoggedIn = authRepository.isLoggedIn;
      final isPublicRoute = publicRoutes.contains(state.matchedLocation);

      // Always allow splash
      if (state.matchedLocation == '/splash') {
        return null;
      }

      // Not logged in + accessing protected route -> redirect to login
      if (!isLoggedIn && !isPublicRoute) {
        return '/login';
      }

      // Logged in + on login/register page -> redirect to home
      if (isLoggedIn &&
          (state.matchedLocation == '/login' ||
              state.matchedLocation == '/register')) {
        return '/';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
        routes: [
          GoRoute(
            path: 'success',
            name: 'register-success',
            builder: (context, state) => const RegisterSuccessScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/forgot-password',
        name: 'forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
        routes: [
          GoRoute(
            path: 'sent',
            name: 'forgot-password-sent',
            builder: (context, state) => const ForgotPasswordSentScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/reset-password',
        name: 'reset-password',
        builder: (context, state) {
          final token = state.uri.queryParameters['token'];
          return ResetPasswordScreen(token: token);
        },
      ),
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
        routes: [
          GoRoute(
            path: 'change-password',
            name: 'change-password',
            builder: (context, state) => const ChangePasswordScreen(),
          ),
        ],
      ),
    ],
  );
}
