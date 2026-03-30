import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:base_project/core/di/dependency_injection.dart';

class SamplePage extends ConsumerWidget {
  const SamplePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(sampleControllerProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Sample')),
      body: Center(
        child: Text('$count', style: theme.textTheme.headlineMedium),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () =>
            ref.read(sampleControllerProvider.notifier).increment(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
