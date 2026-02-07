import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'src/core/auth/data/repositories/auth_repository.dart';
import 'src/core/routing/app_router.dart';

part 'main.g.dart';

@riverpod
Future<void> appInitialization(Ref ref) async {
  await ref.read(authRepositoryProvider).initialize();
}

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final initialization = ref.watch(appInitializationProvider);

    return initialization.when(
      loading: () => MaterialApp(
        home: Scaffold(
          backgroundColor: const Color(0xFFF6F5F1),
          body: Center(
            child: SvgPicture.asset(
              'assets/images/logo.svg',
              width: 80,
              height: 80,
            ),
          ),
        ),
      ),
      error: (error, stack) => MaterialApp(
        home: Scaffold(body: Center(child: Text('Error: $error'))),
      ),
      data: (_) {
        final goRouter = ref.watch(goRouterProvider);
        return MaterialApp.router(
          routerConfig: goRouter,
          title: 'Flutter Mobile App Starter',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),
        );
      },
    );
  }
}
