//
//
//
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:flutter_callkit_incoming/entities/entities.dart';

//
//
//
void iniciaMonitorEventosChamado() {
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
}
