import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:talker_flutter/talker_flutter.dart';

import 'package:base_project/features/auth/presentation/pages/login_page.dart';
import 'package:base_project/features/sample/presentation/pages/sample_page.dart';

import 'app_route_paths.dart';
import 'home_page.dart';

GoRouter createAppRouter({required Talker talker}) {
  return GoRouter(
    initialLocation: AppRoutePaths.home,
    observers: [TalkerRouteObserver(talker)],
    routes: [
      GoRoute(
        path: AppRoutePaths.home,
        builder: (BuildContext context, GoRouterState state) {
          return const HomePage();
        },
      ),
      GoRoute(
        path: AppRoutePaths.sample,
        builder: (BuildContext context, GoRouterState state) {
          return const SamplePage();
        },
      ),
      GoRoute(
        path: AppRoutePaths.login,
        builder: (BuildContext context, GoRouterState state) {
          return const LoginPage();
        },
      ),
    ],
  );
}
