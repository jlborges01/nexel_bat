//
//
//
//
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nexel/comunicacao_api/get/get_busca_parametro_usuario.dart';
import 'package:nexel/comunicacao_api/post/post_adicionar_user_screen.dart';
import 'package:nexel/comunicacao_api/post/post_enviar_mensagem_texto_chat.dart';
import 'package:nexel/comunicacao_api/post/post_update_mensagem_lida.dart';
import 'package:nexel/database_sqlite/sqlite_buscar_codigo_ultima_mensagem_lida.dart';
import 'package:nexel/database_sqlite/sqlite_buscar_lista_chat.dart';
import 'package:nexel/database_sqlite/sqlite_buscar_lista_mensagens.dart';
import 'package:nexel/database_sqlite/sqlite_buscar_tamanho_font_chat.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_mensagem.dart';
import 'package:collection/collection.dart';
import 'package:nexel/models/model_mensagem_chat.dart';
import 'package:nexel/screens/screen_chat/method/chat_atualizar_lista_chat_sqlite_dados_servidor.dart';
import 'package:nexel/screens/screen_chat/method/chat_atualizar_lista_mensagem_sqlite_dados_servidor.dart';
import 'package:nexel/screens/screen_chat/method/chat_buscar_data_hora_mensagem_mais_nova.dart';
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

  bool primeiraAtualizacao = true;
  int intervaloAtualizacaoListas = 1;
  String dataAnterior = '';

  bool usuarioPodeAdicionarNovoChat = false;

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
    primeiraAtualizacao = true;
    //
    loopAtualizarListasDadosVindosSqlite();
    //
    loopBuscarDadosServidorAtualizarSqlite();
    //
    enviarAtualizacaoScreen(descricaoScreen: 'ScreenChat');

    usuarioPodeAdicionarNovoChat = false;

    buscarParametroAdicionarChat();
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
  void loopAtualizarListasDadosVindosSqlite() async {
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
          //
          atualizarListaChat(listaChat);
          //
        } else {
          //
          chatListaMensagens.clear();
          gerandoListaChats = false;
          update(['areaListaChat']);
          //
        }

        //
        // busca mensagens de acordo com o chat selecionado
        if (chatSelecionadoCodRecord != '') {
          if (codRecordChatAnterior != chatSelecionadoCodRecord) {
            codRecordChatAnterior = chatSelecionadoCodRecord;
            dataHoraUltimaMensagemChat = DateTime(2025, 1, 1);
            listaMensagensChat.clear();
            primeiraAtualizacao = true;
            dataAnterior = '';
          }
          buscaListaMensagensSqlite();
        }

        await Future.delayed(Duration(seconds: intervaloAtualizacaoListas));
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
  void buscaListaMensagensSqlite() async {
    //
    try {
      //
      List<dynamic> jsonMensagens = await buscaListaMensagemSqlite(
        chatSelecionadoCodRecord: chatSelecionadoCodRecord,
        dataHoraUltimaMensagem: DateFormat(
          'yyyy-MM-dd HH:mm:ss',
        ).format(dataHoraUltimaMensagemChat),
      );

      //
      if (jsonMensagens.isEmpty){
        return;
      }

      //
      for (int x = 0; x < jsonMensagens.length; x++) {
        //
        MensagemChat msg = MensagemChat();
        msg.codRecord = jsonMensagens[x]['cod_record_mensagem'];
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

      rolarParaFinal();

      update(['listaMensagens']);

      //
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
  void atualizarListaChat(List<dynamic> listaChat) async {
    //
    List<Mensagem> listaTemporaria = [];

    //
    for (int x = 0; x < listaChat.length; x++) {
      //
      String dataMensagem = '';
      //
      if (listaChat[x]['dtt_record'] != '') {
        dataMensagem = buscarDataHoraMensagemMaisNova(dataHoraRegistro: listaChat[x]['dtt_record']);
      }
      //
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
      //
    }

    //
    if (primeiraPesquisaListaChats || (listaTemporaria.length != chatListaMensagens.length)) {
      //
      primeiraPesquisaListaChats = false;
      chatListaMensagens = listaTemporaria;
      gerandoListaChats = false;
      update(['listaChat']);
      update(['areaListaChat']);
      //
    } else {
      //
      for (int x = 0; x < listaTemporaria.length; x++) {
        //
        final comparaMensagem = const DeepCollectionEquality().equals(
          chatListaMensagens[x].toJson(),
          listaTemporaria[x].toJson(),
        );

        if (!comparaMensagem) {
          chatListaMensagens[x] = listaTemporaria[x];
          gerandoListaChats = false;
          update(['listaChat']);
          update(['areaListaChat']);
        }
      }
    }

    gerandoListaChats = false;
  }

  //
  //
  //
  //------------------------------------------
  void loopBuscarDadosServidorAtualizarSqlite() async {
    //
    while (procurarNovasMensagensLista) {
      //
      if (chatSelecionadoCodRecord == '') {
        if (listaMensagensChat.isNotEmpty) {
          listaMensagensChat.clear();
          //update();
        }
      }

      //
      // atualiza a lista de chat´s
      String resp = await buscarChatListServidorAtualizarSqlite(
        chatSelecionadoCodRecord: chatSelecionadoCodRecord,
      );

      if( resp == 'autenticacao_token' ){
        procurarNovasMensagensLista = false;
      }


      // atualiza a lista de mensagens de acordo com o último codRecordMensagem
      if (Globais.codRecordUltimaMensagemLida == 'start') {
        buscarCodigoUltimaMensagemLidaSqlite();
      } else {
        String resposta = await buscarMensagemChatServidorAtualizarSqlite();

        if( resposta == 'autenticacao_token' ){
          procurarNovasMensagensLista = false;
        }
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
  //--------------------------------------------------------
  void rolarParaFinal() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (scrollController.hasClients) {
        if (primeiraAtualizacao == true) {
          primeiraAtualizacao = false;
          scrollController.jumpTo(scrollController.position.maxScrollExtent * 3);
        } else {
          scrollController.jumpTo(scrollController.position.maxScrollExtent);
        }
      }
    });
  }

  //
  //
  //--------------------------------------------------------
  void updateMensagemLida() {
    try {
      //
      if (chatSelecionadoCodRecord == '') return;

      postUpdateMensagemLida(codRecordChat: chatSelecionadoCodRecord);
      //
    } catch (e) {
      print('erro updateMensagemLida: $e');
    }
    //
  }

  //
  //
  //---------------------------------------
  Future<String> enviarMensagemChat() async {
    try {
      if (mensagemTextoController.text.trim() == '' || chatSelecionadoCodRecord == '') return '';

      String resposta = await postEnviarMensagemTextoChat(
        chatSelecionadoCodRecord: chatSelecionadoCodRecord,
        mensagemTexto: mensagemTextoController.text.trim(),
      );

      print('resposta [$resposta]');

      if (resposta == 'erro') {
        print('vai retornar erro');
        return 'erro';
      }

      mensagemTextoController.text = '';

      return 'sucesso';
    } catch (e) {
      print('erro enviarMensagemChat: $e');
      return 'erro';
    }
  }

  //
  //
  //
  Future<void> buscarParametroAdicionarChat() async {

    try{

      usuarioPodeAdicionarNovoChat = false;

      String resposta = await getBuscarParametroUsuario(
        inCodRecordUser: usuario.codRecord!,
        inValGrupo: 'gerais',
        inDesParametro: 't_183'  // se o usuario pode adicionar novo chat
      );

      if( resposta != 'erro' ){

        if(resposta == '1'){
          usuarioPodeAdicionarNovoChat = true;
        }

      }

      update(['iconeAdicionarChat']);
      update(['areaListaChat']);

    }catch(e){
      print('erro buscarParametroAdicionarChat: $e');
    }

  }

  //
  //
}
