//
//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//
class ControllerChamadoAguardando extends GetxController {
  //
  //
  static ControllerChamadoAguardando get to => Get.find();

  //
  //
  TextEditingController comentarioController = TextEditingController();

  //
  //
  //
  @override
  void onInit() {
    super.onInit();
    print('onInit');
  }

  //
  //
  //
  @override
  void onClose() {
    print('close');
    super.onClose();
  }

  //
  //
  //
  //
  void chamadoNaoAceito() async {
    //
    try {
      // json que será enviado para a API
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "codRecordChamado": Globais.codRecordChamadoCriado,
        "desComentario": comentarioController.text,
        "desMotivo": 'not_answered',
      };

      //
      // monta a url
      String url = '/nexel/chamado/cancelarchamado';

      //
      // aguarda a resposta da API
      String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

      //
      // valida a resposta da API
      if (respostaServidor == 'erro' || respostaServidor == 'falha') {
        return;
      }

      //
      //
      Get.toNamed('/home');
      //
    } catch (e) {
      print('erro: [$e]');
    }
    //
  }

  //
  //
  //
  //
  void chamadoCanceladoPeloUsuario() async {
    //
    try {
      // json que será enviado para a API
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "codRecordChamado": Globais.codRecordChamadoCriado,
        "desComentario": '',
        "desMotivo": 'canceled_user',
      };

      //
      // monta a url
      String url = '/nexel/chamado/cancelarchamado';

      //
      // aguarda a resposta da API
      String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

      //
      // valida a resposta da API
      if (respostaServidor == 'erro' || respostaServidor == 'falha') {
        return;
      }
      //
    } catch (e) {
      print('erro: [$e]');
    }
    //
  }

  //
  //
  //
}
