import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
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
        return _DeepLinkHandler(
          router: goRouter,
          child: MaterialApp.router(
            routerConfig: goRouter,
            title: 'Flutter Mobile App Starter',
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              useMaterial3: true,
            ),
          ),
        );
      },
    );
  }
}

class _DeepLinkHandler extends StatefulWidget {
  final GoRouter router;
  final Widget child;

  const _DeepLinkHandler({required this.router, required this.child});

  @override
  State<_DeepLinkHandler> createState() => _DeepLinkHandlerState();
}

class _DeepLinkHandlerState extends State<_DeepLinkHandler> {
  final _appLinks = AppLinks();

  @override
  void initState() {
    super.initState();
    _handleInitialLink();
    _appLinks.uriLinkStream.listen(_navigateToUri);
  }

  Future<void> _handleInitialLink() async {
    final uri = await _appLinks.getInitialLink();
    if (uri != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _navigateToUri(uri);
      });
    }
  }

  void _navigateToUri(Uri uri) {
    final path = uri.path;
    if (path.isEmpty) return;
    final target = uri.query.isNotEmpty ? '$path?${uri.query}' : path;
    if (path == '/reset-password' || path.startsWith('/reset-password')) {
      widget.router.go(target);
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
