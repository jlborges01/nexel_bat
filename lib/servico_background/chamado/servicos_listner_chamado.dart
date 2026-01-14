





//
//
//
//
import 'package:flutter_callkit_incoming_yoer/entities/call_event.dart';
import 'package:flutter_callkit_incoming_yoer/flutter_callkit_incoming.dart';
import 'package:nexel/comunicacao_api/post/post_atualizar_status_chamado_accepted.dart';
import 'package:nexel/comunicacao_api/post/post_atualizar_status_chamado_background.dart';
import 'package:nexel/comunicacao_api/post/post_atualizar_status_chamado_rejected.dart';

//
//
//
//
Future<void> ativarListenersCallkitIncoming() async {
  try {
    FlutterCallkitIncoming.onEvent.listen((CallEvent? event) async {
      if (event == null) return;

      switch (event.event) {
        case Event.actionCallAccept:
          await FlutterCallkitIncoming.endAllCalls();
          await postAtualizarStatusChamadoBackgroundAccepted(
            inCodRecordChamado: event.body!['id'],
            inStatusChamado: 'accepted',
          );
          break;
        case Event.actionCallDecline:
          await FlutterCallkitIncoming.endAllCalls();
          await postAtualizarStatusChamadoBackgroundRejected(
            inCodRecordChamado: event.body!['id'],
            inStatusChamado: 'not_answered',
          );
          break;
        case Event.actionCallTimeout:
          await FlutterCallkitIncoming.endAllCalls();
          await postAtualizarStatusChamadoBackground(
            inCodRecordChamado: event.body!['id'],
            inStatusChamado: 'not_answered',
          );
          break;
        case Event.actionCallEnded:
        case Event.actionCallCallback:
        case Event.actionCallToggleHold:
        case Event.actionCallToggleMute:
        case Event.actionCallToggleDmtf:
        case Event.actionCallToggleGroup:
        case Event.actionCallToggleAudioSession:
        case Event.actionDidUpdateDevicePushTokenVoip:
        case Event.actionCallCustom:
        case Event.actionCallIncoming:
        case Event.actionCallStart:
          break;
      }
    });
  } catch (e) {
    print('erro ao escutar eventos do callkit no background: $e');
  }
}
