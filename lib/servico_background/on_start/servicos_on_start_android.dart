//
//
//
//

import 'dart:async';
import 'dart:ui';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_callkit_incoming_yoer/flutter_callkit_incoming.dart';
import 'package:nexel/servico_background/chamado/servicos_listner_chamado.dart';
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
    //await service.setForegroundNotificationInfo(
    //  title: 'Serviço ativo',
    //  content: 'Executando tarefas em background…',
    //);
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
  service.on('stopService').listen((_) async {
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
      String respostaBuscaNotificacao = await buscarNovasMensagensNotificacao(codRecordChat:
      codRecordChat);

      if( respostaBuscaNotificacao == 'autenticacao_token' ) {
        print('passou aqui autenticacao_token');
        service.invoke('token');
        ipServidor = '';
        nomeDevice = '';
        ipDevice = '';
        codRecordUser = '';
        token = '';
      }

    }
    //

    await Future.delayed(Duration(seconds: 2));
    //
  }
}


