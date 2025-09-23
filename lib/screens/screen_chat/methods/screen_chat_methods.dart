//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//
Future<String> pesquisarMensagemListaChat(BuildContext context) async {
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
    String url = '/nexel/usuario/listamensagens';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiGet(
      bodySend,
      url,
      usuario.token ?? '',
    );

    if (respostaServidor == 'autenticacao_token') {
      Globais.procurarNovasMensagensLista = false;
      Get.toNamed('/semcomunicacao');
    }
    //
    // resposta com erro
    if (respostaServidor == 'erro') {
      print('erro ao buscar novas notificaçoes');
    }

    return respostaServidor;
  } catch (e) {
    print('erro ao pesquisar mensagem nova [$e]');
  }
  //
  return '';
} //
