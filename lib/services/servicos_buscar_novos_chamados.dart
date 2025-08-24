//
//
//
//import 'package:flutter/material.dart';

//
//
//
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/models/model_usuario.dart';
import 'dart:convert';

import 'package:nexel/services/servicos_notificacao_chamado.dart';

bool chamadoSendoNotificado = false;

//
//
//
void buscarNovosChamado(Usuario usuario) async {
  try {
    //
    if (chamadoSendoNotificado) return;

    // chama api para pesquisar novos chamados
    String listaNovoChamado = await _pesquisarNovoChamado(usuario);

    //
    if (listaNovoChamado == 'erro' ||
        listaNovoChamado == '' ||
        listaNovoChamado == '[]') {
      return;
    }

    //
    List<dynamic> jsonChamado = [];

    jsonChamado = json.decode(listaNovoChamado);

    for (var chamado in jsonChamado) {
      //
      print('achou chamado cod_record = [${chamado['cod_record_chamado']}]');

      showCallNotificationChamado(chamado['cod_record_chamado']);

      chamadoSendoNotificado = true;
    }

    //
  } catch (e) {
    print('erro buscarNovosChamado():  [$e]');
  }
}

//
//
//
Future<String> _pesquisarNovoChamado(Usuario usuario) async {
  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
    };

    //
    // monta a url
    String url = '/nexel/usuario/getchamado';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiGet(
      bodySend,
      url,
      usuario.token ?? '',
    );

    //
    // resposta com erro
    if (respostaServidor == 'erro') {
      print('erro ao buscar novo chamado');
      return 'erro';
    }

    return respostaServidor;
  } catch (e) {
    print('erro _pesquisarNovoChamado(): $e');
  }
  //
  return '';
  //
}
