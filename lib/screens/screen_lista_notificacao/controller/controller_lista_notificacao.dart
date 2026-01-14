//
//
//
//
import 'dart:convert';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/get/get_busca_detalhe_mensagem.dart';
import 'package:nexel/comunicacao_api/get/get_buscar_lista_notificacao.dart';
import 'package:nexel/comunicacao_api/post/post_adicionar_user_screen.dart';
import 'package:nexel/comunicacao_api/post/post_excluir_notificacao.dart';
import 'package:nexel/comunicacao_api/post/post_excluir_todas_notificacao.dart';
import 'package:nexel/models/model_mensagem.dart';
import 'package:nexel/models/model_notificacao.dart';
import 'package:encrypt/encrypt.dart' as encrypt;

//
//
//
//------------------------------------------
final key = encrypt.Key.fromUtf8('1234512345123451'); // 16 bytes
final iv = encrypt.IV.fromUtf8('5432154321543215'); // 16 bytes
final encrypter = encrypt.Encrypter(encrypt.AES(key));

//
//
//
//------------------------------------------
class ControllerListaNotificacao extends GetxController {
  //
  static ControllerListaNotificacao get to => Get.find();

  List<Notificacao> listaNotificacao = [];
  bool carregando = true;
  Mensagem mensagemDetalhe = Mensagem();
  bool erroLeitura = false;
  Notificacao notificacaoSelecionada = Notificacao();

  //
  //
  //------------------------------------------
  @override
  void onInit() {
    super.onInit();
    print('iniciou o controller lista notificacao');
    buscaListaNotificacao();
    enviarAtualizacaoScreen(descricaoScreen: 'ScreenListaNotificacao');

  }

  //
  //
  //------------------------------------------
  @override
  void onClose() {
    print('[ControllerListaNotificacao] onClose hash=$hashCode');
    super.onClose();
  }

  //
  //
  //------------------------------------------
  Future<void> buscaListaNotificacao() async {
    try {
      //
      carregando = true;
      erroLeitura = false;
      //
      update(['listaNotificacao']);

      listaNotificacao = [];
      //
      String respostaServidor = await getBuscarListaNotificacao();

      //
      // resposta com erro
      if (respostaServidor == 'erro') {
        print('erro ao buscar novas notificaçoes');
        //
        carregando = false;
        //
        erroLeitura = true;
        //
        update(['listaNotificacoes']);
        //
        return;
      }

      List<dynamic> jsonNotificacoes = json.decode(respostaServidor);

      for (int x = 0; x < jsonNotificacoes.length; x++) {
        //
        Notificacao novaNotificacao = Notificacao();
        novaNotificacao.codRecordNotificacao = jsonNotificacoes[x]['cod_record_notificacao'];
        novaNotificacao.tipoNotificacao = jsonNotificacoes[x]['tipo_notificacao'];
        novaNotificacao.dataHoraNotificacao = jsonNotificacoes[x]['data_hora_notificacao'];
        novaNotificacao.jsonNotificacao = jsonNotificacoes[x]['des_notificacao'];

        // quando for mensagem do chat
        if (novaNotificacao.tipoNotificacao == 'texto' ||
            novaNotificacao.tipoNotificacao == 'imagem') {
          Map<String, dynamic> jsonNot = jsonDecode(novaNotificacao.jsonNotificacao);
          novaNotificacao.remetente = jsonNot['remetente'];
          novaNotificacao.codRecordMensagem = jsonNot['codRecordMensagem'];
          novaNotificacao.profilePicture = base64Decode(jsonNot['profilePicture'] ?? '');
          if (novaNotificacao.tipoNotificacao == 'texto') {
            novaNotificacao.mensagem = encrypter.decrypt(
              encrypt.Encrypted.fromBase64(jsonNot['mensagem']),
              iv: iv,
            );
          } else {
            novaNotificacao.mensagem = '\uD83D\uDCF7';
          }
        }

        // quando for chamado
        if (novaNotificacao.tipoNotificacao == 'chamado') {
          Map<String, dynamic> jsonNot = jsonDecode(novaNotificacao.jsonNotificacao);
          novaNotificacao.remetente = jsonNot['remetente'] ?? '';
          novaNotificacao.departamento = jsonNot['departamento'] ?? '';
          novaNotificacao.workcenter = jsonNot['workcenter'] ?? '';
          novaNotificacao.equipamento = jsonNot['equipamento'] ?? '';
          novaNotificacao.motivo = jsonNot['motivo'] ?? '';
          novaNotificacao.profilePicture = base64Decode(jsonNot['profilePicture'] ?? '');
        }

        // quando for chamado
        if (novaNotificacao.tipoNotificacao == 'performance') {
          Map<String, dynamic> jsonNot = jsonDecode(novaNotificacao.jsonNotificacao);
          novaNotificacao.remetente = jsonNot['remetente'] ?? '';
          novaNotificacao.mensagem = jsonNot['mensagem'] ?? '';
        }

        //
        listaNotificacao.add(novaNotificacao);
        //
      }

      //
      carregando = false;

      //
      update(['listaNotificacoes']);
      //
    } catch (e) {
      print('erro em buscaListaNotificacao: $e');
      //
      carregando = false;
      update(['listaNotificacoes']);
    }
  }

  //
  //
  //
  //------------------------------------------
  void excluirNotificacao(BuildContext context , String codRecordNotificacao) {
    try {

      AwesomeDialog(
        context: context,
        dialogType: DialogType.question,
        width: 500,
        headerAnimationLoop: false,
        animType: AnimType.rightSlide,
        showCloseIcon: true,
        closeIcon: const Icon(Icons.close_fullscreen_outlined),
        title: '',
        desc: 't_108'.tr,
        onDismissCallback: (type) {},
        btnCancelOnPress: () {
          return;
        },
        btnOkOnPress: () {
          removerItemListaNotificacao(codRecordNotificacao);
        },
        btnCancelText: 't_009'.tr,
        btnOkText: 't_008'.tr,
      ).show();


      //
    } catch (e) {
      print('erro em excluirNotificacao: $e');
    }
  }


  //
  //
  //
  void removerItemListaNotificacao(String codRecordNotificacao) async {

    erroLeitura = false;
    //
    String respostaServidor = await postExcluirNotificacao(codRecordNotificacao: codRecordNotificacao);

    // resposta com erro
    if (respostaServidor == 'erro') {
      erroLeitura = true;
      update(['listaNotificacoes']);
      return;
    }

    listaNotificacao.removeWhere((notif) => notif.codRecordNotificacao == codRecordNotificacao);

    //buscaListaNotificacao();
    update(['listaNotificacoes']);

  }


  //
  //
  //------------------------------------------
  void excluirTodasNotificacao() async {
    //
    try {
      //
      String respostaServidor = await postExcluirTodasNotificacao();

      // resposta com erro
      if (respostaServidor == 'erro') {
        print('erro ao buscar novas notificaçoes');
        return;
      }
      //
      buscaListaNotificacao();
      //
    } catch (e) {
      print('erro em excluirTodasNotificacao: $e');
    }
  }

  //
  //
  //------------------------------------------
  Future<void> buscarDetalheMensagem(String codRecordMensagem) async {
    try {
      //

      String respostaServidor = await getBuscaDetalheMensagem(codRecordMensagem: codRecordMensagem);

      // resposta com erro
      if (respostaServidor == 'erro') {
        print('erro ao buscar detalhe da mensagem');
        return;
      }

      List<dynamic> jsonMensagem = json.decode(respostaServidor);

      mensagemDetalhe.profilePicture = base64Decode(jsonMensagem[0]['profile_picture']);

      mensagemDetalhe.nomeExibicao = jsonMensagem[0]['nome_exibicao'] ?? '';
      mensagemDetalhe.dttRecord = jsonMensagem[0]['dtt_record'] ?? '';
      mensagemDetalhe.indTipoMensagem = jsonMensagem[0]['ind_tipo_mensagem'] ?? '';
      mensagemDetalhe.valMensagemTexto = encrypter.decrypt(
        encrypt.Encrypted.fromBase64(jsonMensagem[0]['val_mensagem_texto']),
        iv: iv,
      );
      //
      update();
      //
    } catch (e) {
      print('erro em buscarDetalheMensagem: $e');
      //
    }
  }

  //
  //
  //
}
