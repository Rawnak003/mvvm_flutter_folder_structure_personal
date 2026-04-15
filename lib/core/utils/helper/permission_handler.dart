import 'package:permission_handler/permission_handler.dart';

import '../../constants/enums.dart';

extension PermissionStatusMapper on PermissionStatus {
  AppPermissionStatus toAppStatus() {
    if (isGranted) return AppPermissionStatus.granted;
    if (isDenied) return AppPermissionStatus.denied;
    if (isPermanentlyDenied) {
      return AppPermissionStatus.permanentlyDenied;
    }
    if (isRestricted) return AppPermissionStatus.restricted;
    if (isLimited) return AppPermissionStatus.limited;

    return AppPermissionStatus.denied;
  }
}

class AppPermissionHandler {
  AppPermissionHandler._();

  static Future<AppPermissionStatus> ensure(
      Permission permission,
      ) async {
    final currentStatus = await permission.status;

    if (currentStatus.isGranted) {
      return AppPermissionStatus.granted;
    }

    final requestedStatus = await permission.request();
    return requestedStatus.toAppStatus();
  }
}