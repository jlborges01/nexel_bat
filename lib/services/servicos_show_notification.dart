//
//
//
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:nexel/services/servicos_background.dart';

//
//
//
Future<void> showNotification(
  String usuarioNotificacao,
  String textoMensagem,
  String horaMensagem,
) async {
  //
  const AndroidNotificationDetails androidPlatformChannelSpecifics =
      AndroidNotificationDetails(
        'canal_mensagem_2',
        'Notificações Simples',
        channelDescription: 'Canal para notificações simples em background',
        color: Color(0xFFFFFFFF),
        colorized: true,
        importance: Importance.max,
        priority: Priority.max,
        ticker: 'ticker',
      );
  //
  const NotificationDetails platformChannelSpecifics = NotificationDetails(
    android: androidPlatformChannelSpecifics,
  );
  //
  await flutterLocalNotificationsPlugin.show(
    Random().nextInt(1000000),
    '$usuarioNotificacao  -  \u23F0 $horaMensagem',
    textoMensagem,
    platformChannelSpecifics,
  );
  //
}
