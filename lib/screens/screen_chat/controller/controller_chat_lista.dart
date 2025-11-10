//
//
//
//
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nexel/database_sqlite/sqlite_buscar_codigo_ultima_mensagem_lida.dart';
import 'package:nexel/database_sqlite/sqlite_buscar_lista_chat.dart';
import 'package:nexel/database_sqlite/sqlite_buscar_lista_mensagens.dart';
import 'package:nexel/database_sqlite/sqlite_buscar_tamanho_font_chat.dart';
import 'package:nexel/models/model_mensagem.dart';
import 'package:collection/collection.dart';
import 'package:nexel/models/model_mensagem_chat.dart';
import 'package:nexel/screens/screen_chat/method/chat_atualizar_lista_chat_sqlite_dados_servidor.dart';
import 'package:nexel/screens/screen_chat/method/chat_atualizar_lista_mensagem_sqlite_dados_servidor.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:encrypt/encrypt.dart' as encrypt;

//
//
//
final key = encrypt.Key.fromUtf8('1234512345123451'); // 16 bytes
final iv = encrypt.IV.fromUtf8('5432154321543215'); // 16 bytes
final encrypter = encrypt.Encrypter(encrypt.AES(key));

//
//
//------------------------------------------
class ControllerChat extends GetxController {
  //
  static ControllerChat get to => Get.find<ControllerChat>();

  //
  bool primeiraPesquisaListaChats = true;
  bool gerandoListaChats = true;
  bool procurarNovasMensagensLista = true;
  List<Mensagem> chatListaMensagens = [];
  bool erroLeitura = false;
  int indiceSelecionado = -1;

  // -- chat direto
  List<MensagemChat> listaMensagensChat = [];
  bool gerandoListaChatDireto = false;
  ScrollController scrollController = ScrollController();
  String chatSelecionadoCodRecord = '';
  String chatSelecionadoNome = '';
  String chatSelecionadoIndGrupo = '';
  Uint8List chatSelecionadoProfile = Uint8List(0);
  FocusNode focusNode = FocusNode();
  TextEditingController mensagemTextoController = TextEditingController();

  //
  bool loopAtualizarMensagemChat = false;
  String codRecordChatAnterior = '';
  DateTime dataHoraUltimaMensagemChat = DateTime(2025, 1, 1);

  //
  //
  //
  //------------------------------------------
  @override
  void onInit() {
    super.onInit();
    //
    print('[ControllerChat] onInit hash=$hashCode');
    //
    buscarParametroTamanhoFonteChatSqlite();
    //
    chatSelecionadoCodRecord = '';
    //
    primeiraPesquisaListaChats = true;
    procurarNovasMensagensLista = true;
    //
    buscaListaChatSqlite();
    //
    loopBuscarDadosServidorAtualizarSqlite();
    //
  }

  //
  //
  //
  //------------------------------------------
  @override
  void onClose() {
    procurarNovasMensagensLista = false;
    super.onClose();
  }

  //
  //
  //
  //------------------------------------------
  void buscaListaChatSqlite() async {
    //
    try {
      //
      while (procurarNovasMensagensLista) {
        //
        // busca dados na tabela tb_chat_list
        List<dynamic> listaChat = await buscarListaChatSqlite();

        // quando encontrar valor...
        // atualiza a lista de chat
        if (listaChat.isNotEmpty) {
          atualizarChatListaMensagens(listaChat);
        }

        gerandoListaChats = false;

        //
        // busca mensagens de acordo com o chat selecionado
        if (chatSelecionadoCodRecord != '') {
          if (codRecordChatAnterior != chatSelecionadoCodRecord) {
            codRecordChatAnterior = chatSelecionadoCodRecord;
            dataHoraUltimaMensagemChat = DateTime(2025, 1, 1);
            listaMensagensChat.clear();
          }
          buscaMensagemChatSqlite();
        }

        update();

        print('atualizou chat list buscando no sqlite...');

        await Future.delayed(Duration(seconds: 2));
      }
    } catch (e) {
      print('erro buscaListaChat: $e');
    }
    //
  }

  //
  //
  //
  //------------------------------------------
  void buscaMensagemChatSqlite() async {
    //
    try {
      //
      List<dynamic> jsonMensagens = await buscaListaMensagemSqlite(
        chatSelecionadoCodRecord: chatSelecionadoCodRecord,
        dataHoraUltimaMensagem: dataHoraUltimaMensagemChat.toIso8601String(),
      );
      //
      if (jsonMensagens.isEmpty) return;
      //
      String dataAnterior = '';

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

        dataHoraUltimaMensagemChat = DateTime.parse(jsonMensagens[x]['dtt_record']);

        listaMensagensChat.add(msg);
        //
      }

      //
    } catch (e) {
      print('erro buscaListaMensagemChat: $e');
    }
    //
  }

  //
  //
  //
  //------------------------------------------
  void atualizarChatListaMensagens(List<dynamic> listaChat) async {
    //
    List<Mensagem> listaTemporaria = [];

    for (int x = 0; x < listaChat.length; x++) {
      String dataMensagem = buscarDataHoraMensagemMaisNova(
        dataHoraRegistro: listaChat[x]['dtt_record'],
      );

      Mensagem novaMensagem = Mensagem();
      novaMensagem.codRecordChat = listaChat[x]['cod_record_chat'] ?? '';
      novaMensagem.indGrupo = listaChat[x]['ind_grupo'] ?? '';
      novaMensagem.nomeExibicao = listaChat[x]['nome_exibicao'] ?? '';
      novaMensagem.indTipoMensagem = listaChat[x]['ind_tipo_mensagem'] ?? '';
      novaMensagem.valMensagemTexto = listaChat[x]['val_mensagem_texto'] ?? '';
      novaMensagem.dttRecord = dataMensagem;
      novaMensagem.profilePicture = base64Decode(listaChat[x]['profile_picture'] ?? '');
      novaMensagem.qtdMensagensNaoLidas = listaChat[x]['qtd_mensagens_nao_lidas'] ?? '0';
      //
      listaTemporaria.add(novaMensagem);
    }

    if (primeiraPesquisaListaChats || (listaTemporaria.length != chatListaMensagens.length)) {
      primeiraPesquisaListaChats = false;
      chatListaMensagens = listaTemporaria;
    } else {
      for (int x = 0; x < listaTemporaria.length; x++) {
        final comparaMensagem = const DeepCollectionEquality().equals(
          chatListaMensagens[x].toJson(),
          listaTemporaria[x].toJson(),
        );

        if (!comparaMensagem) {
          chatListaMensagens[x] = listaTemporaria[x];
        }
      }
    }
  }

  //
  //
  //
  //------------------------------------------
  void loopBuscarDadosServidorAtualizarSqlite() async {
    //
    while (procurarNovasMensagensLista) {

      if (chatSelecionadoCodRecord == '') {
        if (listaMensagensChat.isNotEmpty){
          listaMensagensChat.clear();
          update();
        }
      }

      //
      // atualiza a lista de chat´s
      await buscarChatListServidorAtualizarSqlite();

      print('codUltima [${Globais.codRecordUltimaMensagemLida}]');
      // atualiza a lista de mensagens de acordo com o último codRecordMensagem
      if (Globais.codRecordUltimaMensagemLida == 'start') {
        buscarCodigoUltimaMensagemLidaSqlite();
      }else{
        await buscarMensagemChatServidorAtualizarSqlite();
      }
      //
      await Future.delayed(Duration(seconds: 2));
      //
    }
    //
  }

  //
  //
  //
  //------------------------------------------
  String buscarDataHoraMensagemMaisNova({required String dataHoraRegistro}) {
    DateTime dttRecord = DateTime.parse(dataHoraRegistro);

    String dataAtual = DateFormat('yyyy-MM-dd').format(DateTime.now());
    String dataRecord = DateFormat('yyyy-MM-dd').format(dttRecord);
    String dataMensagemMaisRecente = DateFormat('HH:mm').format(dttRecord);

    if (dataAtual != dataRecord) {
      dataMensagemMaisRecente = DateFormat('dd/MM').format(dttRecord);
    }
    return dataMensagemMaisRecente;
  }

  //
  //
  //
  //------------------------------------------
  void pararLeituraListaNovasMensagens() {
    procurarNovasMensagensLista = false;
  }

  //
  //
  //
  //------------------------------------------
  void reiniciarLeituraListaNovasMensagens() {
    //monitoraListaNovasMensagens();
    procurarNovasMensagensLista = true;
  }

  //
  //
  //
}
