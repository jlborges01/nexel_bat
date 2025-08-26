//
//
//
import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_callkit_incoming/entities/entities.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get_utils/src/extensions/export.dart';
import 'package:nexel/models/model_usuario.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:nexel/services/servicos_buscar_novos_chamados.dart';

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
    FlutterCallkitIncoming.onEvent.listen((CallEvent? event) {
      switch (event!.event) {
        //
        case Event.actionCallDecline:
          print('chamado Decline');
          FlutterCallkitIncoming.endAllCalls();
          break;

        //
        case Event.actionCallAccept:
          print('chamado Accept');
          FlutterCallkitIncoming.endAllCalls();
          break;

        //
        case Event.actionCallTimeout:
          FlutterCallkitIncoming.endAllCalls();
          break;

        case Event.actionCallIncoming:
          break;

        case Event.actionCallStart:
          break;

        case Event.actionCallEnded:
          break;

        case Event.actionCallConnected:
          break;

        case Event.actionCallCallback:
          break;

        case Event.actionCallCustom:
          break;

        case Event.actionCallToggleHold:
          break;
        case Event.actionCallToggleMute:
          break;
        case Event.actionCallToggleDmtf:
          break;
        case Event.actionCallToggleGroup:
          break;
        case Event.actionCallToggleAudioSession:
          break;
        case Event.actionDidUpdateDevicePushTokenVoip:
          break;
      }
    });

    //
    service.on('usuario').listen((event) {
      usuario = Usuario.fromJson(event!);
    });

    //
    Timer.periodic(Duration(seconds: 5), (timer) async {
      try {
        //
        if (service is AndroidServiceInstance &&
            !await service.isForegroundService()) {
          print('passou aqui teste teste test');
          return;
        }

        //if (pararTimer) {
        //  print('parou o serviço');
        // timer.cancel();
        //}

        if (usuario.codRecord == null || usuario.codRecord.toString().isEmpty) {
          print('não vai fazer nada, nenhum usuario conectado');
        } else {
          print('usuario [${usuario.codRecord}] nome [${usuario.nomeUsuario}]');

          //
          // verificar se tem novo chamado
          buscarNovosChamado(usuario);
        }
      } catch (t) {
        print('erro timer [$t]');
      }

      //
    });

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
