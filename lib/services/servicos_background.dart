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
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:nexel/services/servicos_buscar_novos_chamados.dart';

//
//
//

Usuario usuario = Usuario();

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

    //
    final service = FlutterBackgroundService();

    await service.configure(
      androidConfiguration: AndroidConfiguration(
        onStart: onStart,
        autoStart: true,
        isForegroundMode: true,
        notificationChannelId: 'canal_mensagem',
        initialNotificationTitle: 't_092'.tr,
        initialNotificationContent: 't_093'.tr, // deve estar no AndroidManifest
      ),
      iosConfiguration: IosConfiguration(),
    );

    //
    // awesome notification
    AwesomeNotifications().initialize('resource://drawable/logo_nexel', [
      NotificationChannel(
        channelKey: 'call_channel',
        enableVibration: true,
        enableLights: true,
        channelName: 'Chamadas',
        channelDescription: 'Notificações de chamadas recebidas',
        importance: NotificationImportance.High,
        defaultColor: const Color.fromARGB(255, 16, 24, 146),
        playSound: true,
        channelShowBadge: true,
        criticalAlerts: true,
        locked: true, // impede que seja removida sem ação
      ),
    ]);

    // Listener para ações
    AwesomeNotifications().setListeners(
      onActionReceivedMethod: onActionReceivedMethod,
    );

    //
    //
  } catch (e) {
    print('erro inicializarConfiguracaoServicoBackground() [$e]');
  }
}

//
//
//
@pragma('vm:entry-point')
Future<void> onActionReceivedMethod(ReceivedAction action) async {
  if (action.buttonKeyPressed == 'ACCEPT') {
    debugPrint('✅ Atendeu a chamada');
  } else if (action.buttonKeyPressed == 'DECLINE') {
    debugPrint('❌ Recusou a chamada');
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
      //service.setForegroundNotificationInfo(
      //  title: "Nexel",
      //  content: "monitorando chamados para o usuário logado...",
      //);

      service.on('stopService').listen((event) {
        service.stopSelf();
      });
      //
    }

    //
    service.on('usuario').listen((event) {
      usuario = Usuario.fromJson(event!);
    });

    //
    Timer.periodic(Duration(seconds: 5), (timer) async {
      //
      if (service is AndroidServiceInstance &&
          !await service.isForegroundService()) {
        return;
      }

      if (usuario.codRecord == null || usuario.codRecord.toString().isEmpty) {
        print('não vai fazer nada, nenhum usuario conectado');
      } else {
        print('usuario [${usuario.codRecord}] nome [${usuario.nomeUsuario}]');

        //
        // verificar se tem novo chamado
        buscarNovosChamado(usuario);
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
