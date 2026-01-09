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
   final androidDetails = AndroidNotificationDetails(
    kLocalChannelId,
    kLocalChannelName,
    channelDescription: kLocalChannelDesc,
    importance: Importance.high,
    priority: Priority.high,
    playSound: true,
    //
    category: AndroidNotificationCategory.message,
    styleInformation:  MessagingStyleInformation(
      Person(
        name: 'Nexel',
        key: 'nexel_key',
      ),
      conversationTitle: remetente,
      messages: [
        Message(
          mensagem,
          DateTime.now(),
          Person(name: remetente),
        ),
      ],
    ),
    autoCancel: true,
    visibility: NotificationVisibility.private,
    //
    enableVibration: true,
    fullScreenIntent: true,
  );


  final details = NotificationDetails(android: androidDetails);

  await local.show(
    Random().nextInt(100), // id notificacao
    remetente, // remetente
    mensagem, // mensagem
    details, // configuração
  );
}
