import 'package:base_project/core/logging/talker_singleton.dart';
import 'package:base_project/core/permissions/app_permission_requester.dart';
import 'package:base_project/core/network/dio_factory.dart';
import 'package:base_project/core/router/app_router.dart';
import 'package:base_project/core/services/upload_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:talker/talker.dart';

/// [Talker] dùng chung (log, Dio, route observer, Riverpod observer).
final talkerProvider = Provider<Talker>((ref) => appTalker);

/// HTTP client — `ref.watch(dioProvider)`.
final dioProvider = Provider<Dio>((ref) => createConfiguredDio());

/// [GoRouter] — `ref.watch(appRouterProvider)`.
final appRouterProvider = Provider<GoRouter>((ref) {
  return createAppRouter(talker: appTalker);
});

/// Xin runtime permissions (camera, location, gallery/photos, notifications, ...).
final permissionRequesterProvider = Provider<AppPermissionRequester>(
  (ref) => const AppPermissionRequester(),
);

/// Upload multipart (retry + progress stream + cancel).
final uploadServiceProvider = Provider<UploadService>(
  (ref) => UploadService(ref.watch(dioProvider)),
);
