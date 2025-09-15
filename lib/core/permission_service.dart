import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  static Future<bool> ensureLocation() async {
    final status = await Permission.locationWhenInUse.status;
    if (status.isGranted) return true;

    final asked = await Permission.locationWhenInUse.request();
    if (asked.isGranted) return true;

    if (asked.isPermanentlyDenied) {
      await openAppSettings();
    }
    return false;
  }

  static Future<bool> ensureCamera() async {
    final status = await Permission.camera.status;
    if (status.isGranted) return true;

    final asked = await Permission.camera.request();
    if (asked.isGranted) return true;

    if (asked.isPermanentlyDenied) {
      await openAppSettings();
    }
    return false;
  }
}