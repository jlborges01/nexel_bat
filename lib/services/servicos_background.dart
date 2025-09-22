//
//
//
import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get_utils/src/extensions/export.dart';
import 'package:nexel/models/model_usuario.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:nexel/services/servicos_timer_background.dart';
//import 'package:nexel/services/servicos_monitar_eventos_chamado.dart';

//
//
//

Usuario usuario = Usuario();

bool pararTimer = false;

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

//
// configurações iniciais do serviço que roda em background
//
void ininializarConfiguracoesServicoBackground() async {
  //
  try {
    //
    print('iniciou a configuração');

    //
    final service = FlutterBackgroundService();

    //
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'canal_mensagem',
      'Nexel - notificações',
      description: 'Serviço de notificação rodando',
      importance: Importance.max,
    );
    //
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);
    //
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    //
    const InitializationSettings initializationSettings =
        InitializationSettings(android: initializationSettingsAndroid);
    //
    await flutterLocalNotificationsPlugin.initialize(initializationSettings);

    await service.configure(
      androidConfiguration: AndroidConfiguration(
        onStart: onStart,
        autoStart: true,
        isForegroundMode: true,
        notificationChannelId: 'canal_mensagem',
        initialNotificationTitle: 't_092'.tr,
        initialNotificationContent: 't_093'.tr,
      ),
      iosConfiguration: IosConfiguration(),
    );

    //
  } catch (e) {
    print('erro inicializarConfiguracaoServicoBackground() [$e]');
  }
}

//
//
//
@pragma('vm:entry-point')
void onStart(ServiceInstance service) {
  //
  try {
    //
    DartPluginRegistrant.ensureInitialized();

    print('entrou aqui');

    //
    if (service is AndroidServiceInstance) {
      service.on('stopService').listen((event) {
        service.stopSelf();
      });
      //
    }

    // monita eventos de chamada
    //iniciaMonitorEventosChamado();

    //
    service.on('usuario').listen((event) {
      usuario = Usuario.fromJson(event!);
    });

    // chamar o Timer que fica monitorando
    timerServicoBackground(service);

    //
    //
  } catch (e) {
    debugPrint('erro onStart: [$e]');
  }
  //
}

//
//
//
@pragma('vm:entry-point')
Future<bool> onIosBackground(ServiceInstance service) async {
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();
  return true;
}
