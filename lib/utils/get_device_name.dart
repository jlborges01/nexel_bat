//
//
//
//
import 'package:device_info_plus/device_info_plus.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'dart:io';
import 'package:nexel/main.dart';

//
//
//
//
Future<void> getDeviceName() async {
  try {
    final deviceInfo = DeviceInfoPlugin();
    String deviceName;

    if (Platform.isAndroid) {
      final androidInfo = await deviceInfo.androidInfo;
      deviceName = androidInfo.model;
    } else if (Platform.isIOS) {
      final iosInfo = await deviceInfo.iosInfo;
      deviceName = iosInfo.name;
    } else if (Platform.isWindows) {
      final windowsInfo = await deviceInfo.windowsInfo;
      deviceName = windowsInfo.computerName;
    } else {
      deviceName = "Plataforma desconhecida";
    }

    final info = NetworkInfo();
    final wifiIP = await info.getWifiIP();

    usuario.nomeDevice = deviceName;
    usuario.ipDevice = wifiIP;

    print('nomeDevice [${usuario.nomeDevice}]');
    print('ipDevice   [${usuario.ipDevice}]');
    //
  } catch (e) {
    print('erro getDeviceName(): $e');
  }
}
