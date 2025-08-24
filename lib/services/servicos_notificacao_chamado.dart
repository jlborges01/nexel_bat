//
//
//
import 'package:flutter/material.dart';
import 'package:awesome_notifications/awesome_notifications.dart';

//
//
//
Future<void> showCallNotificationChamado(String codRecordChamado) async {
  //
  bool isAllowed = await AwesomeNotifications().isNotificationAllowed();

  if (!isAllowed) {
    await AwesomeNotifications().requestPermissionToSendNotifications();
  }

  AwesomeNotifications().createNotification(
    content: NotificationContent(
      id: -1,
      channelKey: 'call_channel',
      title: '🔔 Chamada de João',
      body: 'atenção novo chamado [$codRecordChamado]...',
      category: NotificationCategory.Call, // estilo de chamada
      notificationLayout: NotificationLayout.Default,
      wakeUpScreen: true,
      autoDismissible: false,
      fullScreenIntent: true, // abre estilo tela cheia (Android)
      locked: true,
      icon: 'resource://drawable/logo_nexel',
    ),
    actionButtons: [
      NotificationActionButton(
        key: 'ACCEPT',
        label: '✅ Atender',
        color: Colors.green,
        autoDismissible: true,
      ),
      NotificationActionButton(
        key: 'DECLINE',
        label: '☎️ Recusar',
        color: Colors.red,
        autoDismissible: true,
      ),
    ],
  );
}
