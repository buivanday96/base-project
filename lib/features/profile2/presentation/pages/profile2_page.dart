import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../di/profile2_providers.dart';
import '../profile2_state.dart';

class Profile2Page extends ConsumerWidget {
  const Profile2Page({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final state = ref.watch(profile2NotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile2')),
      body: Center(
        child: switch (state) {
          Profile2Initial() => _InitialView(theme: theme, onLoad: () => ref.read(profile2NotifierProvider.notifier).load()),
          Profile2Loading() => const _LoadingView(),
          Profile2Success(:final data) => _SuccessView(theme: theme, data: data, onReload: () => ref.read(profile2NotifierProvider.notifier).load()),
          Profile2Error(:final message) => _ErrorView(theme: theme, message: message, onRetry: () => ref.read(profile2NotifierProvider.notifier).retry()),
        },
      ),
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return const CircularProgressIndicator();
  }
}

class _InitialView extends StatelessWidget {
  const _InitialView({required this.theme, required this.onLoad});

  final ThemeData theme;
  final Future<void> Function() onLoad;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('No data yet', style: theme.textTheme.bodyLarge),
          const SizedBox(height: 16),
          FilledButton(onPressed: () => onLoad(), child: const Text('Load')),
        ],
      ),
    );
  }
}

class _SuccessView extends StatelessWidget {
  const _SuccessView({required this.theme, required this.data, required this.onReload});

  final ThemeData theme;
  final String data;
  final Future<void> Function() onReload;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(data, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 16),
          FilledButton.tonal(onPressed: () => onReload(), child: const Text('Reload')),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.theme, required this.message, required this.onRetry});

  final ThemeData theme;
  final String message;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            message,
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.error),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          FilledButton(onPressed: () => onRetry(), child: const Text('Retry')),
        ],
      ),
    );
  }
}
