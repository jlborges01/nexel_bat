//
//
//
//

import 'dart:async';
import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:nexel/servico_background/servicos_confirmar_notificacao.dart';
import 'package:nexel/servico_background/servicos_notificar_dispositivo.dart';
import 'package:nexel/servico_background/servicos_pesquisar_nova_notificacao.dart';
import 'package:encrypt/encrypt.dart' as encrypt;

//
//
//
//
String ipServidor = '';
String nomeDevice = '';
String ipDevice = '';
String codRecordUser = '';
String token = '';

//
//
//
//
final key = encrypt.Key.fromUtf8('1234512345123451'); // 16 bytes
final iv = encrypt.IV.fromUtf8('5432154321543215'); // 16 bytes
final encrypter = encrypt.Encrypter(encrypt.AES(key));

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

  bool telaAberta = true;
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
  // loop principal
  //
  while (continuarRodandoLoopPrincipal) {
    //
    // para manter o background ativo
    if (service is AndroidServiceInstance) {
      await service.setForegroundNotificationInfo(
        title: 'Serviço ativo',
        content: 'Última atualização: ${DateTime.now()}',
      );
    }

    if (telaAberta) {
      telaAberta = true;
    }

    //debugPrint(
    //  'timer tick: ${DateTime.now()} - telaAberta [$telaAberta]  codRecord [$codRecordUser]',
    //);

    //
    if (codRecordUser != '') {
      //
      String notificacaoNova = await pesquisarMensagemNovaChat();

      if (notificacaoNova != '' || notificacaoNova != '[]') {
        //
        enviarNotificacao(notificacaoNova);

        //
      }
    }
    //

    await Future.delayed(Duration(seconds: 2));
    //
  }
}

//
//
//
//
void enviarNotificacao(String notificacaoNova) {
  try {
    List<dynamic> jsonNotificacoes = json.decode(notificacaoNova);

    for (int x = 0; x < jsonNotificacoes.length; x++) {
      //
      Map<String, dynamic> jsonNot = jsonDecode(jsonNotificacoes[x]['des_notificacao']);

      String remetente = '';
      String mensagemDescriptografada = '';
      String mensagem = '';

      //==============================================================
      // notificacao de performance
      //
      if (jsonNotificacoes[x]['tipo_notificacao'] == 'performance') {
        //
        remetente = jsonNot['remetente'] ?? '';
        //
        mensagem = jsonNot['mensagem'] ?? '';
        //
        showNotification('\u{1F4CA} - $remetente', mensagem);
      }

      //==============================================================
      // notificacao de texto
      //
      if (jsonNotificacoes[x]['tipo_notificacao'] == 'texto') {
        //
        remetente = jsonNot['remetente'] ?? '';
        //
        mensagemDescriptografada = encrypter.decrypt(
          encrypt.Encrypted.fromBase64(jsonNot['mensagem']),
          iv: iv,
        );
        //
        showNotification('\u{1F4E9} - $remetente', mensagemDescriptografada);
      }

      //==============================================================
      // notificacao de imagem
      //
      if (jsonNotificacoes[x]['tipo_notificacao'] == 'imagem') {
        //
        remetente = jsonNot['remetente'] ?? '';
        //
        mensagem = '\uD83D\uDCF7';
        //
        showNotification('\u{1F4E9} - $remetente', mensagem);
      }

      //==============================================================
      // vai confirmar notificacao
      //
      confirmarRecebimentoNotificacao(jsonNotificacoes[x]['cod_record_notificacao']);
      //
      //
    }
    //
    //
  } catch (e) {
    print('erro enviarNotificao(): $e');
  }
}
