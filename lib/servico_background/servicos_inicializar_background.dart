//
//
//
import 'package:flutter_background_service/flutter_background_service.dart';
import 'on_start/servicos_on_start_android.dart';

//
//
//
const String kServiceChannelId = 'bg_service_channel_V3';

//
//
//
//

Future<void> initializeBackgroundService() async {
  try {
    final service = FlutterBackgroundService();

    await service.configure(
      androidConfiguration: AndroidConfiguration(
        onStart: onStart,
        autoStart: false, // deixa só o autoStart
        isForegroundMode: true,
        autoStartOnBoot: false,
        notificationChannelId: kServiceChannelId,
        foregroundServiceTypes: [AndroidForegroundType.phoneCall, AndroidForegroundType.dataSync],
        foregroundServiceNotificationId: 888,
      ),
      iosConfiguration: IosConfiguration(onForeground: onStart, onBackground: onIosBackground),
    );

    await service.startService();

  } catch (e) {
    print('erro initializeBackgroundService(): $e');
  }

  // Não chame startService() aqui se autoStart=true
}

//
//
//
//

@pragma('vm:entry-point')
Future<bool> onIosBackground(ServiceInstance service) async {
  return true;
}
