//
//
//
//
import 'dart:convert';

import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';
import 'package:nexel/preferences/preferences_config_chat_direto.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//
class ControllerConfigurarChatDireto extends GetxController {
  //
  //
  static ControllerConfigurarChatDireto get to => Get.find();

  Color corBackgroundTela = Colors.white;

  Color corBackgroundMensagemEnviada = Colors.white;
  Color corLetraMensagemEnviada = Colors.black;
  double tamanhoFonteMensagemEnviada = 12.0;

  Color corBackgroundMensagemRecebida = Colors.white;
  Color corLetraMensagemRecebida = Colors.black;
  double tamanhoFonteMensagemRecebida = 12.0;
  bool habilitarSalvarConfiguracao = false;

  //
  //
  //
  @override
  void onInit() async {
    super.onInit();
    buscarConfiguracaoTelaChatDireto();
  }

  //
  //
  //
  //@override
  //void onClose() {
  //  super.onClose();
  //}

  //
  //
  //
  void buscarConfiguracaoTelaChatDireto() async {
    try {
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "nomeTela": 'chatDireto',
      };

      String url = '/nexel/usuario/configuracaotela';

      String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

      print('resposta [$respostaServidor]');

      //
      // valida a resposta da API
      if (respostaServidor == 'erro') return;

      if (respostaServidor == 'falha') {
        corBackgroundTela = Colors.white;

        corBackgroundMensagemEnviada = Colors.white;
        corLetraMensagemEnviada = Colors.black;
        tamanhoFonteMensagemEnviada = 12.0;

        corBackgroundMensagemRecebida = Colors.white;
        corLetraMensagemRecebida = Colors.black;
        tamanhoFonteMensagemRecebida = 12.0;
      } else {
        //
        // API respondeu com sucesso
        // agora é mapear os dados do usuario que foi selecionado
        Map<String, dynamic> config = jsonDecode(respostaServidor);

        corBackgroundTela = Color(int.parse(config['corBackgroundTela'], radix: 16));
        corBackgroundMensagemEnviada = Color(
          int.parse(config['corBackgroundMensagemEnviada'], radix: 16),
        );
        corLetraMensagemEnviada = Color(int.parse(config['corLetraMensagemEnviada'], radix: 16));
        tamanhoFonteMensagemEnviada = double.parse(config['tamanhoFonteMensagemEnviada']);
        corBackgroundMensagemRecebida = Color(
          int.parse(config['corBackgroundMensagemRecebida'], radix: 16),
        );
        corLetraMensagemRecebida = Color(int.parse(config['corLetraMensagemRecebida'], radix: 16));
        tamanhoFonteMensagemRecebida = double.parse(config['tamanhoFonteMensagemRecebida']);

        update();
      }

      //
      //
    } catch (e) {
      print('erro buscarConfiguracaoTelaChatDireto: [$e]');
    }
  }

  //
  //
  //
  void salvarConfiguracaoTelaChatDireto() async {
    //

    try {
      //
      // atualiza variaveis globais
      Globais.corBackgroundTela = corBackgroundTela;
      Globais.corBackgroundMensagemEnviada = corBackgroundMensagemEnviada;
      Globais.corLetraMensagemEnviada = corLetraMensagemEnviada;
      Globais.tamanhoFonteMensagemEnviada = tamanhoFonteMensagemEnviada;
      Globais.corBackgroundMensagemRecebida = corBackgroundMensagemRecebida;
      Globais.corLetraMensagemRecebida = corLetraMensagemRecebida;
      Globais.tamanhoFonteMensagemRecebida = tamanhoFonteMensagemRecebida;

      //
      // gravar em preferences
      gravarPreferenceConfigChatDireto();

      String configuracaoJson =
          '{"corBackgroundTela":"${corBackgroundTela.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase()}",';
      configuracaoJson +=
          '"corBackgroundMensagemEnviada":"${corBackgroundMensagemEnviada.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase()}",';
      configuracaoJson +=
          '"corLetraMensagemEnviada":"${corLetraMensagemEnviada.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase()}",';
      configuracaoJson += '"tamanhoFonteMensagemEnviada":"$tamanhoFonteMensagemEnviada",';
      configuracaoJson +=
          '"corBackgroundMensagemRecebida":"${corBackgroundMensagemRecebida.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase()}",';
      configuracaoJson +=
          '"corLetraMensagemRecebida":"${corLetraMensagemRecebida.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase()}",';
      configuracaoJson += '"tamanhoFonteMensagemRecebida":"$tamanhoFonteMensagemRecebida"}';

      //
      //
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "nomeTela": 'chatDireto',
        "configuracao": configuracaoJson,
      };

      String url = '/nexel/usuario/configuracaotela';

      await chamarApiPost(bodySend, url, usuario.token ?? '', false);

      //
      //
      //
    } catch (e) {
      print('erro salvarConfiguracaoTelaChatDireto: [$e]');
    }

    habilitarSalvarConfiguracao = false;
    //
    update();
    //
  }

  //
  //
  //
  void atualizaCorBackgroundTela(Color color) {
    corBackgroundTela = color;
    habilitarSalvarConfiguracao = true;
    update();
  }

  //
  //
  //
  void atualizaCorBackgroundMensagemEnviada(Color color) {
    corBackgroundMensagemEnviada = color;
    habilitarSalvarConfiguracao = true;
    update();
  }

  //
  //
  //
  void atualizaCorLetraMensagemEnviada(Color color) {
    corLetraMensagemEnviada = color;
    habilitarSalvarConfiguracao = true;
    update();
  }

  //
  //
  //
  void atualizaTamanhoLetraMensagemEnviada(double tamanho) {
    tamanhoFonteMensagemEnviada = tamanho;
    habilitarSalvarConfiguracao = true;
    update();
  }

  //
  //
  //
  void atualizaCorBackgroundMensagemRecebida(Color color) {
    corBackgroundMensagemRecebida = color;
    habilitarSalvarConfiguracao = true;
    update();
  }

  //
  //
  //
  void atualizaCorLetraMensagemRecebida(Color color) {
    corLetraMensagemRecebida = color;
    habilitarSalvarConfiguracao = true;
    update();
  }

  //
  //
  //
  void atualizaTamanhoLetraMensagemRecebida(double tamanho) {
    tamanhoFonteMensagemRecebida = tamanho;
    habilitarSalvarConfiguracao = true;
    update();
  }
}
