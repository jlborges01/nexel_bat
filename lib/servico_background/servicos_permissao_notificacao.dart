//
//
//
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';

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

    final can = await FlutterCallkitIncoming.canUseFullScreenIntent();

    if (can == false) {
      await FlutterCallkitIncoming.requestFullIntentPermission();
    }

    //
  } catch (e) {
    print('erro solicitarPermissaoNotificacao(): $e');
  }
}
