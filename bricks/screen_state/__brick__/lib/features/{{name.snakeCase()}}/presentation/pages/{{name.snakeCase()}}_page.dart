import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../di/{{name.snakeCase()}}_providers.dart';
import '../{{name.snakeCase()}}_state.dart';

class {{name.pascalCase()}}Page extends ConsumerWidget {
  const {{name.pascalCase()}}Page({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final state = ref.watch({{name.camelCase()}}NotifierProvider);

    {{#error_as_snackbar}}
    ref.listen<{{name.pascalCase()}}State>(
      {{name.camelCase()}}NotifierProvider,
      (_previous, next) {
        if (next is {{name.pascalCase()}}Error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(next.message)),
          );
        }
      },
    );
    {{/error_as_snackbar}}

    return Scaffold(
      appBar: AppBar(
        title: const Text('{{name.pascalCase()}}'),
      ),
      body: Center(
        child: switch (state) {
          {{name.pascalCase()}}Initial() => _InitialView(
              theme: theme,
              onLoad: () =>
                  ref.read({{name.camelCase()}}NotifierProvider.notifier).load(),
            ),
          {{name.pascalCase()}}Loading() => const _LoadingView(),
          {{name.pascalCase()}}Success(:final data) => _SuccessView(
              theme: theme,
              data: data,
              onReload: () => ref
                  .read({{name.camelCase()}}NotifierProvider.notifier)
                  .{{#with_refresh}}refresh(){{/with_refresh}}{{^with_refresh}}load(){{/with_refresh}},
            ),
          {{name.pascalCase()}}Error(:final message) => _ErrorView(
              theme: theme,
              message: message,
              onRetry: () => ref
                  .read({{name.camelCase()}}NotifierProvider.notifier)
                  .retry(),
            ),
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
  const _InitialView({
    required this.theme,
    required this.onLoad,
  });

  final ThemeData theme;
  final Future<void> Function() onLoad;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'No data yet',
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => onLoad(),
            child: const Text('Load'),
          ),
        ],
      ),
    );
  }
}

class _SuccessView extends StatelessWidget {
  const _SuccessView({
    required this.theme,
    required this.data,
    required this.onReload,
  });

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
          Text(
            data,
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 16),
          FilledButton.tonal(
            onPressed: () => onReload(),
            child: const Text('Reload'),
          ),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({
    required this.theme,
    required this.message,
    required this.onRetry,
  });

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
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.error,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => onRetry(),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}

