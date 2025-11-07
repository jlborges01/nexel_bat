//
//
//
//
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/database_sqlite/sqlite_crud.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_mensagem.dart';
import 'package:collection/collection.dart';
import 'package:nexel/models/model_mensagem_chat.dart';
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
  DateTime dataHoraUltimaMensagemChat = DateTime(2025,1,1);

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
    buscarParametroTamanhoFonteChat();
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
    if (Globais.codRecordUltimaMensagemLida == 'start') {
      buscarCodigoUltimaMensagemLida();
    }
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
  //-----------------------------------------
  void buscarCodigoUltimaMensagemLida() async {
    //
    try {
      //
      String sql = '''
        select cod_record_mensagem 
        from tb_chat
        where cod_record_user = ?
        order by dtt_record desc 
        limit 1
      ''';
      List<dynamic> parametros = [usuario.codRecord];
      List<dynamic> resposta = await SqliteCrud.selectSqlite(sql: sql, parametros: parametros);
      if (resposta.isNotEmpty) {
        Globais.codRecordUltimaMensagemLida = resposta[0]['cod_record_mensagem'];
      } else {
        Globais.codRecordUltimaMensagemLida = '';
      }
      //
    } catch (e) {
      print('erro buscarCodigoUltimaMensagemLida: $e');
    }
    //
  }


  //
  //
  //------------------------------------------
  void buscaListaChatSqlite() async {
    //
    try {
      //
      String sql = '''select *
                      from tb_chat_list
                      where cod_record_user = ?
                      order by dtt_record desc  
                   ''';

      List<dynamic> parametros = [usuario.codRecord];

      while (procurarNovasMensagensLista) {
        //
        // busca dados na tabela tb_chat_list
        List<dynamic> listaChat = await SqliteCrud.selectSqlite(
          sql: sql,
          parametros: parametros, //
        );

        if (listaChat.isNotEmpty) {
          atualizarChatListaMensagens(listaChat);
        }

        gerandoListaChats = false;

        //
        // busca mensagens de acordo com o chat selecionado
        if( chatSelecionadoCodRecord != ''){
          if( codRecordChatAnterior != chatSelecionadoCodRecord ){
            codRecordChatAnterior = chatSelecionadoCodRecord;
            dataHoraUltimaMensagemChat = DateTime(2025,1,1);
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
  //------------------------------------------
  void buscaMensagemChatSqlite() async {
    //
    try {
      //
      print('buscando mensagem chat');
      //
    } catch (e) {
      print('erro buscaListaMensagemChat: $e');
    }
    //
  }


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
  //------------------------------------------
  void loopBuscarDadosServidorAtualizarSqlite() async {
    //
    while (procurarNovasMensagensLista) {
      //
      await buscarChatListServidorAtualizarSqlite();

      //
      if (chatSelecionadoCodRecord != '') {
        //buscaMensagemChatServidorAtualizaSqlite();
        print('busca dados do servidor para gravar no sqlite ');
      } else {
        listaMensagensChat.clear();
      }
      //
      await Future.delayed(Duration(seconds: 2));
      //
    }
    //
  }

  //
  //
  //------------------------------------------
  Future<void> buscarChatListServidorAtualizarSqlite() async {
    //
    try {
      //
      //
      String sql = '''select cod_record_chat                        
                      from tb_chat_list
                      where cod_record_user = ?
                   ''';

      List<dynamic> parametros = [usuario.codRecord];

      var listaCodRecordSqlite = await SqliteCrud.selectSqlite(
        sql: sql,
        parametros: parametros, //
      );

      String listaCodRecordApi = await pesquisarMensagemListaChat();

      if (listaCodRecordApi != 'erro') {
        List<dynamic> jsonApi = jsonDecode(listaCodRecordApi);

        // 3. Extrair os IDs de cada lista
        final idsLocal = listaCodRecordSqlite.map((item) => item['cod_record_chat']).toSet();
        final idsApi = jsonApi.map((item) => item['cod_record_chat']).toSet();
        final idsParaRemover = idsLocal.difference(idsApi);

        if (idsParaRemover.isNotEmpty) {
          await SqliteCrud.excluirChatList(idsParaRemover);
        }

        if (jsonApi.isNotEmpty) {
          await SqliteCrud.insertChatList(chatList: jsonApi);
        }
      }

      print('atualizou chat list buscando no servidor...');

      //
    } catch (e) {
      print('erro sincronismoSqliteBancoServidor: $e');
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
  //------------------------------------------
  Future<String> pesquisarMensagemListaChat() async {
    try {
      //erroLeitura.value = false;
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
      String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

      if (respostaServidor == 'autenticacao_token') {
        procurarNovasMensagensLista = false;
        Get.offNamed('/semcomunicacao');
      }
      //
      // resposta com erro
      if (respostaServidor == 'erro') {
        print('erro ao buscar novas notificaçoes');
        //erroLeitura.value = true;
        update();
      }

      return respostaServidor;
    } catch (e) {
      print('erro ao pesquisar mensagem nova [$e]');
    }
    //
    return '';
  } //

  //
  //
  //------------------------------------------
  void deletarChatSelecionado(String codRecordChat) async {
    try {
      // vai verificar se o servidor responde
      var bodySend = {
        "device": usuario.nomeDevice,
        "ipAddress": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "codRecordChat": codRecordChat,
      };

      // monta a url
      String url = '/nexel/usuario/deletarchat';

      String respostaServidor = await chamarApiPost(bodySend, url, usuario.token.toString(), false);

      if (respostaServidor == 'autenticacao_token') {
        Get.offNamed('/semcomunicacao');
      }
    } catch (e) {
      print('erro: [$e');
    }
  }

  //
  //
  //------------------------------------------
  Future<void> buscarParametroTamanhoFonteChat() async {
    try {
      String sql = '''
                    select val_valor 
                    from tb_parameter 
                    where cod_record_user = ? 
                    and val_parameter = ?
                  ''';

      List<dynamic> parametros = [];
      parametros.add(usuario.codRecord);
      parametros.add('chat_font_size');

      var tamanho = await SqliteCrud.selectSqlite(sql: sql, parametros: parametros);

      if (tamanho.isEmpty) {
        sql = '''
            insert into tb_parameter 
            (
              cod_record_user , 
              val_parameter , 
              val_valor 
            )
            values( ? , ? , ? )
        ''';
        parametros = [];
        parametros.add(usuario.codRecord);
        parametros.add('chat_font_size');
        parametros.add(Globais.tamanhoFonteChat);

        await SqliteCrud.insertSqlite('tb_parameter', sql, parametros);
        //
      } else {
        Globais.tamanhoFonteChat = double.parse(tamanho[0]['val_valor']);
        Globais.tamanhoFonteChatTemp = Globais.tamanhoFonteChat;
      }

      //
    } catch (exception) {
      print(exception.toString());
    }
  }

  //
  //
  //------------------------------------------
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
