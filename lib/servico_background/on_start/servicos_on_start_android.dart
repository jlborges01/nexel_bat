//
//
//
//

import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_callkit_incoming_yoer/entities/call_event.dart';
import 'package:flutter_callkit_incoming_yoer/flutter_callkit_incoming.dart';
import 'package:nexel/comunicacao_api/post/post_atualizar_status_chamado_background.dart';
import 'package:nexel/servico_background/notificacao/servicos_buscar_novas_mensagens.dart';
import 'package:nexel/servico_background/chamado/servicos_buscar_novos_chamados.dart';

//
//
//
//
String ipServidor = '';
String nomeDevice = '';
String ipDevice = '';
String codRecordUser = '';
String token = '';
String codRecordChat = '';
bool telaAberta = true;

//
//
//
//

@pragma('vm:entry-point')
void onStart(ServiceInstance service) async {
  //
  // REGISTRA plugins no isolate de background
  //WidgetsFlutterBinding.ensureInitialized();

  //
  DartPluginRegistrant.ensureInitialized();

  if (service is AndroidServiceInstance) {
    await service.setAsForegroundService();
    await service.setForegroundNotificationInfo(
      title: 'Serviço ativo',
      content: 'Executando tarefas em background…',
    );
  }

  bool continuarRodandoLoopPrincipal = true;

  //
  //
  ativarListenersCallkitIncoming();

  //
  //
  //
  service.on('dispose').listen((_) {
    continuarRodandoLoopPrincipal = false;
  });

  //
  // recebe os dados do usuario
  //
  service.on('usuario').listen((parametroCodRecordUser) {
    try {
      if (parametroCodRecordUser != null) {
        ipServidor = parametroCodRecordUser['ipServidor'] ?? '';
        nomeDevice = parametroCodRecordUser['nomeDevice'] ?? '';
        ipDevice = parametroCodRecordUser['ipDevice'] ?? '';
        codRecordUser = parametroCodRecordUser['codRecordUser'] ?? '';
        token = parametroCodRecordUser['token'] ?? '';
      } else {
        codRecordUser = '';
      }
    } catch (e) {
      print('erro');
    }
  });

  //
  // recebe os dados do usuario
  //
  service.on('chatAberto').listen((parametroCodRecordChat) {
    try {
      if (parametroCodRecordChat != null) {
        codRecordChat = parametroCodRecordChat['codRecordChat'] ?? '';
      } else {
        codRecordChat = '';
      }
    } catch (e) {
      print('erro');
    }
  });

  //
  // Comandos
  //
  service.on('stop').listen((_) async {
    continuarRodandoLoopPrincipal = false;
    await service.stopSelf();
  });

  //
  //
  // para manter o background ativo
  if (service is AndroidServiceInstance) {
    await service.setForegroundNotificationInfo(
      title: 'Serviço ativo',
      content: 'Última atualização: ${DateTime.now()}',
    );
  }

  //
  // loop principal
  //
  while (continuarRodandoLoopPrincipal) {
    //
    // para manter o background ativo

    if (service is AndroidServiceInstance) {
      await service.setForegroundNotificationInfo(title: 'Nexel', content: '${DateTime.now()}');
    }

    //print('timer tick: ${DateTime.now()} - codRecord [$codRecordUser]');

    //
    if (codRecordUser != '') {
      //
      //
      // buscar novos chamados direcionados para o usuario
      final qtdChamadosAtivos = await FlutterCallkitIncoming.activeCalls();

      if (qtdChamadosAtivos.length == 0) {
        buscarNovosChamados();
      }

      //
      // busca novas notificações
      buscarNovasMensagensNotificacao(codRecordChat: codRecordChat);
    }
    //

    await Future.delayed(Duration(seconds: 2));
    //
  }
}

Future<void> ativarListenersCallkitIncoming() async {
  try {
    FlutterCallkitIncoming.onEvent.listen((CallEvent? event) async {
      if (event == null) return;

      switch (event.event) {
        case Event.actionCallAccept:
          await FlutterCallkitIncoming.endAllCalls();
          //print('-----------------------------------');
          //print('aceitou a chamada  =   ${event.body}');
          //print('id do chamado = ${event.body!['id']}');
          //print('-----------------------------------');
          await postAtualizarStatusChamadoBackground(
            inCodRecordChamado: event.body!['id'],
            inStatusChamado: 'accepted',
          );
          break;
        case Event.actionCallDecline:
          await FlutterCallkitIncoming.endAllCalls();
          //print('-----------------------------------');
          //print('recusou a chamada  =  ${event.body}');
          //print('id do chamado = ${event.body!['id']}');
          //print('-----------------------------------');
          await postAtualizarStatusChamadoBackground(
            inCodRecordChamado: event.body!['id'],
            inStatusChamado: 'not_answered',
          );
          break;
        case Event.actionCallTimeout:
          await FlutterCallkitIncoming.endAllCalls();
          //print('-----------------------------------');
          //print('timeout da chamada  =  ${event.body}');
          //print('id do chamado = ${event.body!['id']}');
          //print('-----------------------------------');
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
