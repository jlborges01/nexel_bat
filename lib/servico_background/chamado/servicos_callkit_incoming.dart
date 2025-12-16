//
//
//
//------------------------------------------------
import 'package:flutter_callkit_incoming_yoer/entities/entities.dart';
import 'package:flutter_callkit_incoming_yoer/flutter_callkit_incoming.dart';
import 'package:uuid/uuid.dart';

//
//
//
//------------------------------------------------
void realizarChamadaCallkit({
  required String nomeRemetente,
  required String localChamado
}) async {
  //
  try {
    //
    CallKitParams callKitParams = CallKitParams(
      id: Uuid().v4().toString(),
      nameCaller: nomeRemetente,
      appName: 'Nexel',
      handle: localChamado,
      type: 0,
      textAccept: 'Aceitar',
      textDecline: 'Recusar',
      duration: 30000,
      extra: <String, dynamic>{'userId': '1a2b3c4d'},
      headers: <String, dynamic>{'apiKey': 'Abc@123!', 'platform': 'flutter'},
      android: const AndroidParams(
        isCustomNotification: false,
        isShowLogo: false,
        isImportant: true,
        ringtonePath: 'system_ringtone_default',
        backgroundColor: '#0955fa',
        //backgroundUrl: 'https://i.pravatar.cc/500',
        isCustomSmallExNotification: true,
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
  } catch (e) {
    print('Erro ao realizar chamada CallKit: $e');
  }
}
