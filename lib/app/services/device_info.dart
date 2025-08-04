import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:unique_identifier/unique_identifier.dart';

class DeviceInfo {
  static Future<String?> getDeviceId() async {
    try {
      return await UniqueIdentifier.serial;
    } catch (e, s) {
      print("Error $e$s");
      return await getDeviceIdInfoPlus();
    }
  }

  static Future<String?> getDeviceIdInfoPlus() async {
    // return ""; // todo remove this when we remove the device info from the device list     from    the device list
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    try {
      if (Platform.isAndroid) {
        AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        return androidInfo.id;
      } else if (Platform.isIOS) {
        IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
        return iosInfo.identifierForVendor;
      }
    } catch (e) {
      print('Error getting device ID: $e');
    }
    return null;
  }
}
