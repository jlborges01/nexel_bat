//
//
//
//

import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:nexel/servico_background/servicos_pesquisar_nova_notificacao.dart';
import 'servicos_enviar_notificacao.dart';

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
  WidgetsFlutterBinding.ensureInitialized();

  //
  DartPluginRegistrant.ensureInitialized();

  if (service is AndroidServiceInstance) {
    await service.setAsForegroundService();
    await service.setForegroundNotificationInfo(
      title: 'Serviço ativo',
      content: 'Executando tarefas em background…',
    );
  }

  int contadorTelaAberta = 0;
  bool continuarRodandoLoopPrincipal = true;

  //
  //
  //
  service.on('dispose').listen((_) {
    continuarRodandoLoopPrincipal = false;
  });

  //
  // recebe o indicador de tela aberta
  //
  service.on('indicarTelaAberta').listen((_) {
    telaAberta = true;
    contadorTelaAberta = 0;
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
  // tempo para saber se o app está ativo
  //
  Timer.periodic(Duration(seconds: 1), (_) {
    contadorTelaAberta++;
    if (contadorTelaAberta >= 3) {
      contadorTelaAberta = 3;
      telaAberta = false;
    }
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
    /*
    if (service is AndroidServiceInstance) {
      await service.setForegroundNotificationInfo(
        title: 'Serviço ativo',
        content: 'Última atualização: ${DateTime.now()}',
      );
    }
    */

    //print('timer tick: ${DateTime.now()} - telaAberta [$telaAberta]  codRecord [$codRecordUser]');

    //
    if (codRecordUser != '') {
      //
      String notificacaoNova = await pesquisarMensagemNovaChat();

      if (notificacaoNova != 'erro' && notificacaoNova != '' && notificacaoNova != '[]') {
        //
        enviarNotificacao(notificacaoNova, codRecordChat);

        //
      } else {
        if (notificacaoNova == 'autenticacao_token') {
          print('não vai fazer nada porque a API não retornou coisa boa');
          service.invoke('token');
        } else if (notificacaoNova == 'erro') {
          print('não vai fazer nada porque a API não retornou coisa boa');
        } else {
          print('nenhuma notificacao');
        }
      }
    }
    //

    await Future.delayed(Duration(seconds: 2));
    //
  }
}
