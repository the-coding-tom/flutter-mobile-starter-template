import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/auth/data/repositories/auth_repository.dart';
import '../../../core/network/health/health_check_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final health = ref.watch(healthCheckProvider);
    final user = ref.watch(authRepositoryProvider).currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        centerTitle: true,
        actions: [
          // Health status indicator
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Icon(
              health == HealthStatus.healthy
                  ? Icons.cloud_done
                  : health == HealthStatus.checking
                      ? Icons.cloud_sync
                      : Icons.cloud_off,
              color: health == HealthStatus.healthy
                  ? Colors.green
                  : health == HealthStatus.checking
                      ? Colors.orange
                      : Colors.red,
            ),
          ),
          // Logout button
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await ref.read(authRepositoryProvider).logout();
              if (context.mounted) {
                context.go('/login');
              }
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Welcome${user != null ? ', ${user.name}' : ''}!',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            if (user != null)
              Text(
                user.email,
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
            const SizedBox(height: 24),
            // Health status card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      health == HealthStatus.healthy
                          ? Icons.check_circle
                          : health == HealthStatus.checking
                              ? Icons.sync
                              : Icons.error,
                      color: health == HealthStatus.healthy
                          ? Colors.green
                          : health == HealthStatus.checking
                              ? Colors.orange
                              : Colors.red,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Server: ${health.name}',
                      style: const TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
