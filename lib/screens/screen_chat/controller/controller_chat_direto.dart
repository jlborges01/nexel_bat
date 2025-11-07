//
//
//
//
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_mensagem_chat.dart';
import 'package:encrypt/encrypt.dart' as encrypt;

//
//
//
//
final key = encrypt.Key.fromUtf8('1234512345123451'); // 16 bytes
final iv = encrypt.IV.fromUtf8('5432154321543215'); // 16 bytes
final encrypter = encrypt.Encrypter(encrypt.AES(key));

String codRecordAnterior = '';

//
//
//
//
class ControllerChatDireto extends GetxController {
  //
  static ControllerChatDireto get to => Get.find();

  bool procurarNovasMensagens = true;
  bool flagRolarAteFinal = true;
  String ultimoCodRecordMensagemUsuario = '';
  String dataAnterior = '';
  List<MensagemChat> listaMensagensChat = [];
  ScrollController scrollController = ScrollController();
  FocusNode focusNode = FocusNode();
  TextEditingController mensagemTextoController = TextEditingController();
  bool primeiraAtualizacao = true;
  //

  bool habilitarSalvarConfiguracao = false;
  bool erroLeitura = false;
  bool gerandoListaChatDireto = false;
  String chatSelecionadoCodRecord = '';
  String chatSelecionadoNome = '';
  String chatSelecionadoIndGrupo = '';
  Uint8List chatSelecionadoProfile = Uint8List(0);

  //
  //
  //
  @override
  void onInit() async {
    //
    print('iniciando controller chat direto $hashCode');
    //
    //buscarPreferenceConfigChatDireto();
    //
    //if (Globais.chatSelecionadoCodRecord != '') {
      gerandoListaChatDireto = true;
      erroLeitura = false;
    //}

    primeiraAtualizacao = true;
    ultimoCodRecordMensagemUsuario = '';
    buscarNovasMensagens();
    super.onInit();
  }

  //
  //
  //
  @override
  void onClose() {
    procurarNovasMensagens = false;
    super.onClose();
  }


  //
  //
  //
  Future<void> buscarNovasMensagens() async {
    //
    while (procurarNovasMensagens) {
      //
      try {
        //

        if (chatSelecionadoCodRecord != '') {
          //
          if (codRecordAnterior != chatSelecionadoCodRecord) {
            codRecordAnterior = chatSelecionadoCodRecord;
            listaMensagensChat.clear();
            ultimoCodRecordMensagemUsuario = '';
            dataAnterior = '';
            primeiraAtualizacao = true;
            flagRolarAteFinal = true;
            gerandoListaChatDireto = true;
            update();
          }

          //
          await pesquisarMensagemNovas();

          if (flagRolarAteFinal) {
            rolarParaFinal();
            flagRolarAteFinal = false;
          }

          gerandoListaChatDireto = false;

          update();
        }
        //
      } catch (e) {
        print('erro buscarNovasMensagens: $e');
      }
      //
      await Future.delayed(Duration(seconds: 1));
    }
    //
  }

  //
  //
  //
  void rolarParaFinal() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        update();
        if (primeiraAtualizacao == true) {
          primeiraAtualizacao = false;
          scrollController.jumpTo(scrollController.position.maxScrollExtent * 2);
        } else {
          scrollController.jumpTo(scrollController.position.maxScrollExtent);
        }
      }
    });
  }

  //
  //
  //
  Future<void> pesquisarMensagemNovas() async {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordChat": chatSelecionadoCodRecord,
      "codRecordMensagem": ultimoCodRecordMensagemUsuario,
    };

    //
    // monta a url
    String url = '/nexel/usuario/listamensagenschatusuario';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

    print('resposta do Get chat [$hashCode] - [$respostaServidor]');

    if (respostaServidor == 'autenticacao_token') {
      Get.offNamed('/semcomunicacao');
    }

    if (respostaServidor == 'erro') {
      erroLeitura = true;
      return;
    }

    List<dynamic> jsonMensagens = json.decode(respostaServidor);

    erroLeitura = false;

    if (jsonMensagens.isNotEmpty) {
      //
      for (int x = 0; x < jsonMensagens.length; x++) {
        //
        MensagemChat msg = MensagemChat();
        msg.codRecord = jsonMensagens[x]['cod_record'];
        msg.codRecordChat = jsonMensagens[x]['cod_record_chat'];
        msg.indTipoMensagem = jsonMensagens[x]['ind_tipo_mensagem'];
        msg.valMensagemTexto = jsonMensagens[x]['val_mensagem_texto'];
        if (msg.indTipoMensagem == 'texto') {
          msg.valMensagemTexto = encrypter.decrypt(
            encrypt.Encrypted.fromBase64(jsonMensagens[x]['val_mensagem_texto']),
            iv: iv,
          );
        }

        String dataAtual = DateFormat(
          'dd/MM/yyyy',
        ).format(DateTime.parse(jsonMensagens[x]['dtt_record']));

        if (dataAnterior != dataAtual) {
          MensagemChat msgData = MensagemChat();
          msgData.indTipoMensagem = 'data';
          msgData.dttRecord = dataAtual;
          dataAnterior = dataAtual;
          listaMensagensChat.add(msgData);
        }

        msg.dttRecord = DateFormat('HH:mm').format(DateTime.parse(jsonMensagens[x]['dtt_record']));
        msg.codRecordRemetente = jsonMensagens[x]['cod_record_remetente'];

        listaMensagensChat.add(msg);

        update();

        // pega o codRecord da mensagem... e só busca a partir dele
        ultimoCodRecordMensagemUsuario = jsonMensagens[x]['cod_record'];

        //
      }

      flagRolarAteFinal = true;
      erroLeitura = false;

      //
    }
    //
  }

  //
  //
  //
  void enviarImagem(File imagem) async {
    try {
      final bytes = await imagem.readAsBytes();
      final imagemBase64 = base64Encode(bytes);

      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "codRecordChat": chatSelecionadoCodRecord,
        "imagemBase64": imagemBase64,
        "tipo": "arquivo", // controle no back-end
      };

      String url = '/nexel/usuario/addmensagemimagem';

      await chamarApiPost(bodySend, url, usuario.token ?? '', false);

      //
      update();
      //
    } catch (e) {
      print('Erro ao enviar imagem: $e');
    }
  }

  //
  //
  //
  //
  void enviarMensagemTexto(String mensagemTexto) async {
    try {
      //
      // criptografar mensagem
      final textoMensagemCriptografado = encrypter.encrypt(mensagemTexto, iv: iv);
      //
      // json que será enviado para a API
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "codRecordChat": chatSelecionadoCodRecord,
        "textoMensagem": textoMensagemCriptografado.base64.toString(),
      };

      //
      // monta a url
      String url = '/nexel/usuario/addmensagemtexto';

      //
      // aguarda a resposta da API
      await chamarApiPost(bodySend, url, usuario.token ?? '', false);

      mensagemTextoController.text = '';

      //flagRolarAteFinal = true;

      //rolarParaFinal();

      update();
    } catch (e) {
      print('erro enviar mensagem: $e');
    }
  }

  //
  //
  //
}
