//
//
//
//------------------------------------------------
import 'package:flutter_callkit_incoming_yoer/entities/entities.dart';
import 'package:flutter_callkit_incoming_yoer/flutter_callkit_incoming.dart';

//
//
//
//------------------------------------------------
void realizarChamadaCallkit({
  required String inCodRecordChamado,
  required String inNomeRemetente,
  required String inLocalChamado
}) async {
  //
  try {
    //
    CallKitParams callKitParams = CallKitParams(
      id: inCodRecordChamado,
      nameCaller: inNomeRemetente,
      appName: 'Nexel',
      handle: inLocalChamado,
      type: 0,
      textAccept: 'Aceitar',
      textDecline: 'Recusar',
      duration: 30000,
      extra: <String, dynamic>{'codRecordChamado': inCodRecordChamado},
      headers: <String, dynamic>{'nomeRemetente': inNomeRemetente, 'localChamado': inLocalChamado},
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
