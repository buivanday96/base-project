import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'app_route_paths.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: Center(
        child: FilledButton(
          onPressed: () => context.go(AppRoutePaths.sample),
          child: const Text('Open sample feature'),
        ),
      ),
    );
  }
}
