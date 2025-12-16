//
//
//
//

import 'dart:math';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../servicos_inicializar_notificacao.dart';

//
//
//
//

Future<void> showNotification(String remetente, String mensagem) async {
  const androidDetails = AndroidNotificationDetails(
    kLocalChannelId,
    kLocalChannelName,
    channelDescription: kLocalChannelDesc,
    importance: Importance.max,
    priority: Priority.high,
    playSound: true,
    enableVibration: true,
    fullScreenIntent: true,
  );
  const details = NotificationDetails(android: androidDetails);

  await local.show(
    Random().nextInt(100), // id notificacao
    remetente, // remetente
    mensagem, // mensagem
    details, // configuração
  );
}
