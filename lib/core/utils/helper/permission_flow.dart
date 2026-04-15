import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../constants/enums.dart';
import 'permission_dialog_helper.dart';
import 'permission_handler.dart';

class PermissionFlow {
  PermissionFlow._();

  /// Generic permission handler (use for ANY permission)
  static Future<bool> requestPermission({
    required BuildContext context,
    required Permission permission,
    required String title,
    required String description,
  }) async {
    final shouldContinue = await PermissionDialogHelper.showPrePermissionDialog(
      context: context,
      title: title,
      description: description,
    );

    if (!shouldContinue) return false;

    final status = await AppPermissionHandler.ensure(permission);

    switch (status) {
      case AppPermissionStatus.granted:
        return true;

      case AppPermissionStatus.denied:
      case AppPermissionStatus.restricted:
      case AppPermissionStatus.limited:
        await PermissionDialogHelper.showPermissionDeniedDialog(
          context: context,
          title: 'Permission Denied',
          description: '$title is required to continue.',
        );
        return false;

      case AppPermissionStatus.permanentlyDenied:
        await PermissionDialogHelper.showOpenSettingsDialog(
          context: context,
          onOpenSettings: () async {
            await openAppSettings();
          },
        );
        return false;
    }
  }

  // =========================
  // 🔹 SHORTCUT METHODS
  // =========================

  static Future<bool> camera(BuildContext context) {
    return requestPermission(
      context: context,
      permission: Permission.camera,
      title: 'Camera Permission',
      description: 'We need camera access to capture photos.',
    );
  }

  static Future<bool> storage(BuildContext context) {
    return requestPermission(
      context: context,
      permission: Permission.storage,
      title: 'Storage Permission',
      description: 'We need storage access to save files.',
    );
  }

  static Future<bool> photos(BuildContext context) {
    return requestPermission(
      context: context,
      permission: Permission.photos,
      title: 'Photos Permission',
      description: 'We need access to your photos.',
    );
  }

  static Future<bool> location(BuildContext context) {
    return requestPermission(
      context: context,
      permission: Permission.location,
      title: 'Location Permission',
      description: 'We need your location to provide services.',
    );
  }

  static Future<bool> microphone(BuildContext context) {
    return requestPermission(
      context: context,
      permission: Permission.microphone,
      title: 'Microphone Permission',
      description: 'We need microphone access for audio features.',
    );
  }

  static Future<bool> notification(BuildContext context) {
    return requestPermission(
      context: context,
      permission: Permission.notification,
      title: 'Notification Permission',
      description: 'We need permission to send notifications.',
    );
  }
}
