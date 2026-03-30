import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:base_project/core/di/dependency_injection.dart';

import 'app_route_paths.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authSessionProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          if (user != null)
            TextButton(
              onPressed: () => ref.read(authSessionProvider.notifier).logout(),
              child: const Text('Đăng xuất'),
            ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (user != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  'Đã đăng nhập: ${user.email}',
                  style: theme.textTheme.titleMedium,
                ),
              ),
            FilledButton(
              onPressed: () => context.go(AppRoutePaths.sample),
              child: const Text('Open sample feature'),
            ),
            const SizedBox(height: 12),
            FilledButton.tonal(
              onPressed: () => context.go(AppRoutePaths.login),
              child: const Text('Đăng nhập'),
            ),
          ],
        ),
      ),
    );
  }
}
