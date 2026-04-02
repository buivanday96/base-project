import 'dart:io' show Platform;

import 'package:permission_handler/permission_handler.dart';

/// Central place to request all app permissions at once.
///
/// UI should show a primer/explanation before calling [requestAll].
final class AppPermissionRequester {
  const AppPermissionRequester();

  Future<Map<Permission, PermissionStatus>> requestAllAppPermissions() async {
    final permissionsToRequest = _permissionsToRequest();

    // Request all runtime permissions in one call.
    return permissionsToRequest.request();
  }

  List<Permission> _permissionsToRequest() {
    final basePermissions = <Permission>[
      Permission.camera,
      Permission.locationWhenInUse,
      Permission.photos,
      Permission.notification,
    ];

    // Android has a separate (legacy) storage permission; iOS doesn't map this
    // usefully, so we request it only on Android.
    if (Platform.isAndroid) {
      return <Permission>[
        ...basePermissions,
        Permission.storage,
      ];
    }

    return basePermissions;
  }
}

