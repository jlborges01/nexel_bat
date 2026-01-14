//
//
//
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

//
//
//
//
final FlutterLocalNotificationsPlugin local = FlutterLocalNotificationsPlugin();

const String kLocalChannelId = 'app_channel_v3';
const String kLocalChannelName = 'App Notifications v3';
const String kLocalChannelDesc = 'Notificações gerais do app v3';

// ===== Serviço em background =====
const String kServiceChannelId = 'bg_service_channel_V3';

const String canalCallkit = 'channel_callkit_v1';

//
//
//
//
Future<void> inicializaServicoNotificacao() async {
  //
  const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
  const initSettings = InitializationSettings(android: androidInit);
  await local.initialize(initSettings);

  final androidPlugin = local
      .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();

  // Canal de notificações gerais
  await androidPlugin?.createNotificationChannel(
    const AndroidNotificationChannel(
      kLocalChannelId,
      kLocalChannelName,
      description: kLocalChannelDesc,
      importance: Importance.high,
      //playSound: true,
      //enableVibration: true,
    ),
  );

  // Canal do FOREGROUND SERVICE
  await androidPlugin?.createNotificationChannel(
    const AndroidNotificationChannel(
      kServiceChannelId,
      'Background Service',
      description: 'Canal do serviço em primeiro plano',
      importance: Importance.low,
      playSound: false,
      enableVibration: false,
      showBadge: false,
    ),
  );

  // Canal do FOREGROUND SERVICE
  await androidPlugin?.createNotificationChannel(
    const AndroidNotificationChannel(
      canalCallkit,
      'CallKit incoming',
      description: 'Canal do callkit',
      importance: Importance.max,
      playSound: true,
      enableVibration: true,
      showBadge: false,
    ),
  );
}
