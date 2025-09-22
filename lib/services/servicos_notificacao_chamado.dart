//
//
//
import 'dart:convert';
import 'dart:io';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:flutter_callkit_incoming/entities/entities.dart';
import 'package:nexel/models/model_estrutura_chamado.dart';
import 'package:nexel/services/servicos_show_notification.dart';
import 'package:path_provider/path_provider.dart';
import 'package:image/image.dart' as img;
import 'package:uuid/uuid.dart';

//
//
//
Future<void> showCallNotificationChamado(EstruturaChamadoModel chamado) async {
  try {
    print('entrou para abrir a chamada');

    //
    //
    //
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

    //String filePath = await base64ToCallKitAvatar(
    //  chamado.profile,
    //  "avatar_123.jpeg",
    //);

    //print('file [$filePath]');

    await showNotification(
      chamado.criadoPor,
      'você tem um novo chamado',
      '15:00',
    );

    String textoChamado =
        '${chamado.desDepartamento}/${chamado.desWorkcenter}/${chamado.desEquipamento} [${chamado.desMotivoChamado}]';

    //
    //
    var currentUuid = Uuid().v4();

    CallKitParams callKitParams = CallKitParams(
      id: currentUuid,
      nameCaller: chamado.criadoPor,
      appName: 'Nexel',
      handle: textoChamado,
      type: 0,
      textAccept: 'Accept',
      textDecline: 'Decline',
      missedCallNotification: NotificationParams(
        showNotification: true,
        isShowCallback: true,
        subtitle: 'Missed call',
        callbackText: 'Call back',
      ),
      callingNotification: const NotificationParams(
        showNotification: true,
        isShowCallback: true,
        subtitle: 'Calling...',
        callbackText: 'Hang Up',
      ),
      duration: 30000,
      extra: <String, dynamic>{'userId': '1a2b3c4d'},
      headers: <String, dynamic>{'apiKey': 'Abc@123!', 'platform': 'flutter'},
      android: const AndroidParams(
        isCustomNotification: false,
        isShowLogo: false,
        isShowFullLockedScreen: true,
        isImportant: true,
        isBot: true,
        logoUrl: '',
        ringtonePath: 'system_ringtone_default',
        backgroundColor: '#0955fa',
        actionColor: '#4CAF50',
        textColor: '#ffffff',
        isShowCallID: false,
      ),
      ios: IOSParams(
        iconName: 'CallKitLogo',
        handleType: 'generic',
        supportsVideo: true,
        maximumCallGroups: 2,
        maximumCallsPerCallGroup: 1,
        audioSessionMode: 'default',
        audioSessionActive: true,
        audioSessionPreferredSampleRate: 44100.0,
        audioSessionPreferredIOBufferDuration: 0.005,
        supportsDTMF: true,
        supportsHolding: true,
        supportsGrouping: false,
        supportsUngrouping: false,
        ringtonePath: 'system_ringtone_default',
      ),
    );

    await FlutterCallkitIncoming.showCallkitIncoming(callKitParams);

    print('chamada ativada');
  } catch (e) {
    print('erro showCallNotificationChamado(): [$e]');
  }
  //
}

//
//
//
Future<String> base64ToCallKitAvatar(
  String base64String,
  String fileName, {
  int maxWidth = 150,
  int maxHeight = 150,
}) async {
  // 1️⃣ Decodifica Base64
  final bytes = base64Decode(base64String);
  img.Image? image = img.decodeImage(bytes);
  if (image == null) throw Exception("Erro ao decodificar a imagem Base64");

  // 2️⃣ Redimensiona mantendo proporção
  img.Image resized = img.copyResize(image, width: maxWidth, height: maxHeight);

  // 3️⃣ Salva como JPEG no cache do app
  final dir = await getTemporaryDirectory();
  final file = File('${dir.path}/$fileName');
  await file.writeAsBytes(img.encodeJpg(resized, quality: 85));

  print("✅ Avatar salvo: ${file.path}");
  return file.path;
}
