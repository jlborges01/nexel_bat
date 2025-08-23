//
//
//
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:nexel/models/model_usuario.dart';
import 'package:nexel/preferences/preferences.dart';
import 'package:nexel/screens/screen_splah.dart';
import 'package:nexel/services/servicos_background.dart';
import 'package:nexel/utils/arquivo_traducoes.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'dart:io';

//
//
//
Usuario usuario = Usuario();
//
//
//
void main() async {
  //
  WidgetsFlutterBinding.ensureInitialized();

  //
  await buscarPreferencias();

  //
  solicitarPermissaoNotificacao();

  //
  getDeviceName();

  //
  ininializarConfiguracoesServicoBackground();

  //
  var idiomaAnteriorA = Globais.idiomaGravadoA;
  var idiomaAnteriorB = Globais.idiomaGravadoB;

  //
  runApp(
    GetMaterialApp(
      translations: LocalString(),
      locale: Locale(idiomaAnteriorA, idiomaAnteriorB),
      debugShowCheckedModeBanner: false,
      home: ScreenSplash(),
    ),
  );
}

//
//
//
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: ScreenSplash());
  }

  //
}

//
//
//
Future<void> solicitarPermissaoNotificacao() async {
  //
  try {
    //
    if (await Permission.notification.isDenied) {
      await Permission.notification.request();
    }

    if (await Permission.phone.status.isDenied) {
      await Permission.phone.request();
    }
    //
  } catch (e) {
    print('erro solicitarPermissaoNotificacao(): $e');
  }
}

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
  } catch (e) {
    print('erro getDeviceName(): $e');
  }
}
