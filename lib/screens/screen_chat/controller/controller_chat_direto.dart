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
  bool gerandoListaChatDireto = true;
  String? chatSelecionadoNome = '';
  String? chatSelecionadoIndGrupo = '';
  Uint8List? chatSelecionadoProfile = Uint8List(0);
  String? chatSelecionadoCodRecord = '';
  ScrollController scrollController = ScrollController();
  FocusNode focusNode = FocusNode();
  TextEditingController mensagemTextoController = TextEditingController();
  bool primeiraAtualizacao = true;
  Color corBackgroundTela = Colors.white;
  Color corBackgroundMensagemEnviada = Colors.white;
  Color corLetraMensagemEnviada = Colors.black;
  double tamanhoFonteMensagemEnviada = 12.0;
  Color corBackgroundMensagemRecebida = Colors.white;
  Color corLetraMensagemRecebida = Colors.black;
  double tamanhoFonteMensagemRecebida = 12.0;
  bool habilitarSalvarConfiguracao = false;
  bool erroLeitura = false;

  //
  //
  //
  @override
  void onInit() async {
    await buscarConfiguracaoTelaChatDireto();
    gerandoListaChatDireto = true;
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
  Future<void> buscarConfiguracaoTelaChatDireto() async {
    //
    try {
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "nomeTela": 'chatDireto',
      };

      String url = '/nexel/usuario/configuracaotela';

      String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '');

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
  Future<void> buscarNovasMensagens() async {
    //
    while (procurarNovasMensagens) {
      //
      try {
        //

        await pesquisarMensagemNovas();

        if (flagRolarAteFinal) {
          rolarParaFinal();
          flagRolarAteFinal = false;
        }

        gerandoListaChatDireto = false;

        update();
        //
      } catch (e) {
        print('erro buscarNovasMensagens: $e');
      }
      //
      await Future.delayed(Duration(seconds: 1));
    }
    //
  }

  void rolarParaFinal() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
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
    erroLeitura = false;
    //gerandoListaChatDireto = true;

    update();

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
    String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '');

    if (respostaServidor == 'autenticacao_token') {
      Get.offNamed('/semcomunicacao');
    }

    if (respostaServidor == 'erro') {
      erroLeitura = true;
      update();
      return;
    }

    List<dynamic> jsonMensagens = json.decode(respostaServidor);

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

        //
        ultimoCodRecordMensagemUsuario = jsonMensagens[x]['cod_record'];

        //
      }

      flagRolarAteFinal = true;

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

      await chamarApiPost(bodySend, url, usuario.token ?? '');

      //
      //flagRolarAteFinal = true;
      //rolarParaFinal();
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
      await chamarApiPost(bodySend, url, usuario.token ?? '');

      mensagemTextoController.text = '';

      //flagRolarAteFinal = true;

      //rolarParaFinal();

      update();
    } catch (e) {
      print('erro enviar mensagem: $e');
    }
  }
}
