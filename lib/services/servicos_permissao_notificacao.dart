//
//
//
import 'package:permission_handler/permission_handler.dart';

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
